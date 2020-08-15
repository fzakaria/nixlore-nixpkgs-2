From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wxpython_4_1: init at 4.1.0
Date: Sat, 15 Aug 2020 07:31:25 +0000
Message-ID: <95462.rc470949713@nixpkgs.nixlore.dev>
In-Reply-To: <95462.patch.4f826b4154d7@nixpkgs.nixlore.dev>
References: <95462@nixpkgs.nixlore.dev> <95462.patch.4f826b4154d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95462#discussion_r470949713
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wxPython/4.1.nix b/pkgs/development/python-modules/wxPython/4.1.nix
> @@ -0,0 +1,124 @@
> [...]
> +
> +  installPhase = ''
> +    ${python.interpreter} setup.py install --skip-build --prefix=$out
> +    wrapPythonPrograms
> +  '';
> +
> +  shellHook = ''
> +    export LD_LIBRARY_PATH=$LD_LIBRARY_PATH${LD_LIBRARY_PATH:+:}$out/${python.sitePackages}/wx

sorry, this should be escaped, so nix doesnt try to interpolate it
```suggestion
    export LD_LIBRARY_PATH=$LD_LIBRARY_PATH''${LD_LIBRARY_PATH:+:}$out/${python.sitePackages}/wx
```
