From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update mongodb to 4.4/5.0
Date: Wed, 27 Oct 2021 09:02:59 +0000
Message-ID: <137939.rc737259213@nixpkgs.nixlore.dev>
In-Reply-To: <137939.rc718096607@nixpkgs.nixlore.dev>
References: <137939@nixpkgs.nixlore.dev> <137939.rc718096607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137939#discussion_r737259213
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/mongodb/mongodb.nix b/pkgs/servers/nosql/mongodb/mongodb.nix
> @@ -95,7 +120,8 @@ in stdenv.mkDerivation rec {
>      "--use-sasl-client"
>      "--disable-warnings-as-errors"
>      "VARIANT_DIR=nixos" # Needed so we don't produce argument lists that are too long for gcc / ld
> -  ] ++ map (lib: "--use-system-${lib}") system-libraries;
> +  ] ++ lib.optionals (versionAtLeast version "4.4") [ "--link-model=static" ]

static is the default, see:
https://github.com/mongodb/mongo/blob/58971da1ef93435a9f62bf4708a81713def6e88c/SConstruct#L476-L481
https://github.com/mongodb/mongo/blob/58971da1ef93435a9f62bf4708a81713def6e88c/SConstruct#L1469-L1471

So I think this is just being explicit about it. I checked the 4.2 and it builds static as well.
