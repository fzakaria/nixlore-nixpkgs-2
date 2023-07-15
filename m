From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] treewide: disable fortify3 hardening flag on more packages
Date: Sat, 15 Jul 2023 06:02:30 +0000
Message-ID: <243211.rc1264338309@nixpkgs.nixlore.dev>
In-Reply-To: <243211.rc1263161538@nixpkgs.nixlore.dev>
References: <243211@nixpkgs.nixlore.dev> <243211.rc1263161538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243211#discussion_r1264338309
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/kitty/default.nix b/pkgs/applications/terminal-emulators/kitty/default.nix
> @@ -94,8 +94,13 @@ buildPythonApplication rec {
> [...]
>  
> -  # Causes build failure due to warning
> -  hardeningDisable = lib.optional stdenv.cc.isClang "strictoverflow";
> +  hardeningDisable = [
> +    # causes redefinition of _FORTIFY_SOURCE
> +    "fortify3"
> +  ] ++ lib.optionals stdenv.cc.isClang [
> +    # Causes build failure due to warning

Thank you for prompting me on this. I'd like to explore fixing the warning entirely in https://github.com/NixOS/nixpkgs/pull/243595.
