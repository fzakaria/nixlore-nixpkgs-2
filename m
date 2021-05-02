From: "mofrim" <mofrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glcontext: init at 2.3.3 and add as moderngl dep
Date: Sun, 02 May 2021 14:54:44 +0000
Message-ID: <121439.rc624707380@nixpkgs.nixlore.dev>
In-Reply-To: <121439.rc624575116@nixpkgs.nixlore.dev>
References: <121439@nixpkgs.nixlore.dev> <121439.rc624575116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121439#discussion_r624707380
X-GitHub-Login: mofrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/glcontext/default.nix b/pkgs/development/python-modules/glcontext/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    sha256 = "16kwrfjijn9bnb48rk17wapmhxq6g9s59zczh65imyncb9k82wkc";
> +  };
> +
> +  disabled = !isPy3k;
> +
> +  buildInputs = [ libGL libX11 ];
> +
> +  # tests fail because they try to open display => doCheck = false.

No, i already tried this. Also it seems like setting LD_LIBRARY_PATH in preCheck doesn't make it to actual checkPhase. When i do that and uncomment checkPhase pytest fails with
```
E       ImportError: cannot import name 'x11' from 'glcontext' (/build/source/glcontext/__init__.py)
```
When i set checkPhase like i did in my commit pytest fails with
```
E       Exception: (standalone) XOpenDisplay: cannot open display
```
The only way to give the included tests a chance would be to provide access display during build. AFAIK it is not possible so far. Still, I created a nix-shell with this `shell.nix` :
``` nix
{ pkgs ? import ./. {} }: with pkgs;
let
  pythonEnv = python38.withPackages (ps: [
      ps.glcontext
      ps.python
      ps.psutil
      ps.pytest
  ]);
in mkShell {
  nativeBuildInputs = [
    pythonEnv
    libGL
    xorg.libX11
  ];
  shellHook = ''
    export LD_LIBRARY_PATH=${libGL}/lib:${xorg.libX11}/lib:$LD_LIBRARY_PATH
  '';
}
```
at the root of my nixpkgs-repo & with glcontext's source dir unpacked through unpackPhase. Like this running `pytest tests/` inside source-dir all tests succeeded. Is there a way to turn this in to a test that works in checkPhase?

Another possibility would be to write some nix-specific tests which don't rely on displays. But i don't know if it makes any sense  for this package.
