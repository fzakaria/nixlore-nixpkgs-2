From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmlint: fix running rmlint --gui
Date: Sun, 14 Jun 2020 11:24:37 +0000
Message-ID: <90267.rc439819342@nixpkgs.nixlore.dev>
In-Reply-To: <90267.rc439805597@nixpkgs.nixlore.dev>
References: <90267@nixpkgs.nixlore.dev> <90267.rc439805597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90267#discussion_r439819342
X-GitHub-Login: flokli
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

`wrapPythonProgramsIn` doesn't work here, as it checks for a python shebang, and `$out/bin/rmlint` itself is no python program.
