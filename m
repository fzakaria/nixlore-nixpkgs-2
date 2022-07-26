From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchurl: disallow specifying both `sha256` and `hash`
Date: Tue, 26 Jul 2022 12:01:55 +0000
Message-ID: <182953.rc929877903@nixpkgs.nixlore.dev>
In-Reply-To: <182953.rc929872751@nixpkgs.nixlore.dev>
References: <182953@nixpkgs.nixlore.dev> <182953.rc929872751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182953#discussion_r929877903
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
> @@ -117,6 +117,9 @@ let
>      else throw "fetchurl requires either `url` or `urls` to be set";
>  
>    hash_ =
> +    # Many other combinations don't make sense, but this is the most common one:
> +    if hash != "" && sha256 != "" then throw "multiple hashes passed to fetchurl" else

Before outright dropping the support I'd go through some time when it just prints an annoying warning.  And I haven't checked the current usage in nixpkgs and tools.  Anyway, that's way bigger than this PR and there's an issue already: https://github.com/NixOS/nixpkgs/issues/77238
