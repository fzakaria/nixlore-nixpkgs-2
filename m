From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchurl: disallow specifying both `sha256` and `hash`
Date: Tue, 26 Jul 2022 11:58:16 +0000
Message-ID: <182953.rc929874731@nixpkgs.nixlore.dev>
In-Reply-To: <182953.rc929872751@nixpkgs.nixlore.dev>
References: <182953@nixpkgs.nixlore.dev> <182953.rc929872751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182953#discussion_r929874731
X-GitHub-Login: viraptor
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

That will only fail on all of them present, so it would have to be a `hash & sha1 || hash & sha256 || hash & sha512 || sha1 & sha256....` or some kind of `(count-non-empty-in [hash sha1 sha256 sha512]) > 1`
