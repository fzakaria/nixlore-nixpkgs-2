From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Always sanitize derivation name
Date: Thu, 31 Mar 2022 17:07:28 +0000
Message-ID: <166383.rc839840746@nixpkgs.nixlore.dev>
In-Reply-To: <166383.rc839832547@nixpkgs.nixlore.dev>
References: <166383@nixpkgs.nixlore.dev> <166383.rc839832547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166383#discussion_r839840746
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
> +  let okRegex = match "^[[:alnum:]+_?=-][[:alnum:]+._?=-]*$";

You don't have to do it for performance anyway, because you'll be optmizing for the rare case.
I can see how it might improve maintainability by DRY, but that may be offset by how ugly the expression may become. You can prove me wrong in a follow-up pr, after we decide whether this whole sanitize-everything idea is good or not :)
