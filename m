From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] runLaTeX: added dependency search path argument.
Date: Mon, 19 Apr 2021 20:45:05 +0000
Message-ID: <119883.rc616165119@nixpkgs.nixlore.dev>
In-Reply-To: <119883.patch.f442957911c2@nixpkgs.nixlore.dev>
References: <119883@nixpkgs.nixlore.dev> <119883.patch.f442957911c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119883#discussion_r616165119
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/nix/default.nix b/pkgs/tools/typesetting/tex/nix/default.nix
> @@ -43,11 +44,11 @@ rec {
> [...]
>    findLaTeXIncludes =
> -    { rootFile
> +    { rootFile, searchPath
>      }:
>  
>      builtins.genericClosure {
> -      startSet = [{key = rootFile;}];
> +      startSet = [{key = toString rootFile;}];

You said, not having this breaks things. Do you understand why?
