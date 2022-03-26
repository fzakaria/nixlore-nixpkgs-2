From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qwt: 6.1 -> 6.2
Date: Sat, 26 Mar 2022 13:23:04 +0000
Message-ID: <165335.rc835764655@nixpkgs.nixlore.dev>
In-Reply-To: <165335.rc835764064@nixpkgs.nixlore.dev>
References: <165335@nixpkgs.nixlore.dev> <165335.rc835764064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165335#discussion_r835764655
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
> @@ -210,7 +210,9 @@ in (kdeFrameworks // plasmaMobileGear // plasma5 // plasma5.thirdParty // kdeGea
>  
>    quazip = callPackage ../development/libraries/quazip { };
>  
> -  qwt = callPackage ../development/libraries/qwt/6.nix { };
> +  qwt = callPackage ../development/libraries/qwt/default.nix { };
> +
> +  qwt6_1 = callPackage ../development/libraries/qwt/6_1.nix { };

That’s a good question. It seems like nothing actually needs qwt5 anymore, so I figured qwt would be 6.2+ going forward, the new qwt6_1 would be for derivations that have to stick to the older version, and 5 could get dropped entirely.
