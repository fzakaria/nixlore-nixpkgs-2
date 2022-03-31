From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Always sanitize derivation name
Date: Thu, 31 Mar 2022 16:35:26 +0000
Message-ID: <166383.rc839812205@nixpkgs.nixlore.dev>
In-Reply-To: <166383.rc839780341@nixpkgs.nixlore.dev>
References: <166383@nixpkgs.nixlore.dev> <166383.rc839780341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166383#discussion_r839812205
X-GitHub-Login: roberth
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
> +  let okRegex = match "^[[:alnum:]+_?=-][[:alnum:]+-._?=]*$";

Nice attention to ``!

Did I mention I hate regex in its usual form? ("usual" because they're impossible to hate in their theoretical form)

half-way spoiler
I took the characters from the docs or whatever, noticed the problem, then proceeded to fix it once instead of twice :face_with_head_bandage:
