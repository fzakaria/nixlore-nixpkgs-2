From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmlint: fix running rmlint --gui
Date: Sun, 14 Jun 2020 08:35:36 +0000
Message-ID: <90267.rc439805597@nixpkgs.nixlore.dev>
In-Reply-To: <90267.patch.35040cfafdba@nixpkgs.nixlore.dev>
References: <90267@nixpkgs.nixlore.dev> <90267.patch.35040cfafdba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90267#discussion_r439805597
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/rmlint/default.nix b/pkgs/tools/misc/rmlint/default.nix
> @@ -17,15 +18,36 @@ stdenv.mkDerivation rec {
> [...]
> +    python3.pkgs.pygobject3
> +    utillinux
>    ];
>  
>    prefixKey = "--prefix=";
>  
> +  postInstall = ''
> +    wrapProgram $out/bin/rmlint \

We usually use `wrapPython` for this.

```
nativeBuildInputs = [
  pythonPackages.wrapPython
];
```

```
  pythonPath = [ python3.pkgs.pygobject3 python3.pkgs.pycairo ];
  # not sure if this line is needed, wrapPythonProgramsIn might already prefix `$out/bin`.
  makeWrapperArgs = ["--prefix" "PATH" ":" "$out/bin"];
  postFixup = ''
    wrapPythonProgramsIn "$out/bin/rmlint" "$out $pythonPath"
  '';
```
