From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Always sanitize derivation name
Date: Tue, 05 Apr 2022 16:23:15 +0000
Message-ID: <166383.rc843011678@nixpkgs.nixlore.dev>
In-Reply-To: <166383.patch.fffabe7500e9@nixpkgs.nixlore.dev>
References: <166383@nixpkgs.nixlore.dev> <166383.patch.fffabe7500e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166383#discussion_r843011678
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -756,7 +756,14 @@ rec {
>         sanitizeDerivationName pkgs.hello
>         => "-nix-store-2g75chlbpxlrqn15zlby2dfh8hr9qwbk-hello-2.10"
>    */
> -  sanitizeDerivationName = string: lib.pipe string [
> +  sanitizeDerivationName =
> +  let okRegex = match "^[[:alnum:]+_?=-][[:alnum:]+._?=-]*$";

Small nit: Nix's regex engine always adds an implicit `^`/`$` the beginning/end respectively, so these aren't needed here
