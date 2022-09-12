From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mongodb: fixes build and sanitize package
Date: Mon, 12 Sep 2022 11:18:17 +0000
Message-ID: <172009.rc968291049@nixpkgs.nixlore.dev>
In-Reply-To: <172009.rc967694995@nixpkgs.nixlore.dev>
References: <172009@nixpkgs.nixlore.dev> <172009.rc967694995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172009#discussion_r968291049
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22594,14 +22594,14 @@ with pkgs;
> [...]
>      boost = boost17x.override { enableShared = false; };
>      inherit (darwin) cctools;
>      inherit (darwin.apple_sdk.frameworks) CoreFoundation Security;
>    };
>  
> -  mongodb-5_0 = callPackage ../servers/nosql/mongodb/5.0.nix {
> +  mongodb-5_0 = callPackage ../servers/nosql/mongodb/v5_0.nix {
>      sasl = cyrus_sasl;

I think it would be possible to use gsasl:
https://www.mongodb.com/docs/manual/reference/program/mongos/#std-option-mongos.--ldapBindSaslMechanisms
