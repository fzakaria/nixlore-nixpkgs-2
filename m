From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qwt: 6.1 -> 6.2
Date: Sat, 26 Mar 2022 17:43:48 +0000
Message-ID: <165335.rc835790328@nixpkgs.nixlore.dev>
In-Reply-To: <165335.rc835764064@nixpkgs.nixlore.dev>
References: <165335@nixpkgs.nixlore.dev> <165335.rc835764064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165335#discussion_r835790328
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

All other issues fully resolved. With my latest force-push this still has `qwt` as the newest version (6.2), with `qwt6_1` as the primary fallback for software that isn't yet working with `qwt 6.2.0`. It appears that `elmerfem` is the only other software still relying on `qwt6_qt4` which remains in `all-packages.nix`.

Let me know if you'd still like to retain `qwt5` inside `qt5-packages`. The last 5.x.x release was 5.2.3 in November of 2012, so it might be okay to drop.
