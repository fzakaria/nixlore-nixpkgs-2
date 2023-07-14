From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] treewide: disable fortify3 hardening flag on more packages
Date: Fri, 14 Jul 2023 00:29:35 +0000
Message-ID: <243211.rc1263161538@nixpkgs.nixlore.dev>
In-Reply-To: <243211.patch.be0667a60bcf@nixpkgs.nixlore.dev>
References: <243211@nixpkgs.nixlore.dev> <243211.patch.be0667a60bcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243211#discussion_r1263161538
X-GitHub-Login: SuperSandro2000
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

Sounds like werror which can be turned off
