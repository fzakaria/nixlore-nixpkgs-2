From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mongodb: fixes build and sanitize package
Date: Sun, 11 Sep 2022 15:29:14 +0000
Message-ID: <172009.rc967846957@nixpkgs.nixlore.dev>
In-Reply-To: <172009.rc967694995@nixpkgs.nixlore.dev>
References: <172009@nixpkgs.nixlore.dev> <172009.rc967694995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172009#discussion_r967846957
X-GitHub-Login: SuperSandro2000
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

Does mongodb even work with gsasl? If so this should rather be a boolean input to enable one or the other.
