From: "hjones2199" <hjones2199@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update mongodb to 4.4/5.0
Date: Tue, 28 Dec 2021 18:02:50 +0000
Message-ID: <137939.rc776019288@nixpkgs.nixlore.dev>
In-Reply-To: <137939.rc776018310@nixpkgs.nixlore.dev>
References: <137939@nixpkgs.nixlore.dev> <137939.rc776018310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137939#discussion_r776019288
X-GitHub-Login: hjones2199
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21435,6 +21436,20 @@ with pkgs;
> [...]
> +    boost = boost170.override { enableShared = false; };
> +    inherit (darwin) cctools;
> +    inherit (darwin.apple_sdk.frameworks) CoreFoundation Security;
> +  };
> +
> +  mongodb-5_0 = callPackage ../servers/nosql/mongodb/v5_0.nix {
> +    sasl = cyrus_sasl;
> +    boost = boost176.override { enableShared = false; };

I'm of the opinion you should always point to the most recent boost library the program works with, not sure why you would want to use the oldest possible.
