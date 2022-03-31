From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Always sanitize derivation name
Date: Thu, 31 Mar 2022 16:57:30 +0000
Message-ID: <166383.rc839832547@nixpkgs.nixlore.dev>
In-Reply-To: <166383.patch.fffabe7500e9@nixpkgs.nixlore.dev>
References: <166383@nixpkgs.nixlore.dev> <166383.patch.fffabe7500e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166383#discussion_r839832547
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

I wonder if we could do all the regex matches from this function in one go. Like a regex that only matches invalid names, in which case it returns all the valid parts.
