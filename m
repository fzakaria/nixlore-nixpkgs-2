From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mongodb: fixes build and sanitize package
Date: Sat, 10 Sep 2022 20:15:25 +0000
Message-ID: <172009.rc967698540@nixpkgs.nixlore.dev>
In-Reply-To: <172009.rc967694995@nixpkgs.nixlore.dev>
References: <172009@nixpkgs.nixlore.dev> <172009.rc967694995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172009#discussion_r967698540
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

Would it be clear which sasl library should be used if we removed it? There seem to be at least 2 options, namely cyrus_sasl and gsasl.
