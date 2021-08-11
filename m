From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] (WIP) Added pdcurses and asciiportal
Date: Wed, 11 Aug 2021 14:39:29 +0000
Message-ID: <132084.rc686897310@nixpkgs.nixlore.dev>
In-Reply-To: <132084.patch.b704ce6f09d1@nixpkgs.nixlore.dev>
References: <132084@nixpkgs.nixlore.dev> <132084.patch.b704ce6f09d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132084#discussion_r686897310
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/PDCurses/default.nix b/pkgs/development/libraries/PDCurses/default.nix
> @@ -0,0 +1,116 @@
> [...]
> +    // lib.attrsets.optionalAttrs (installPhase != null){
> +      installPhase = ''
> +        runHook preInstall
> +
> +        ${installPhase}
> +
> +        runHook postInstall
> +      '';

This can be simplied with dontInstall.
