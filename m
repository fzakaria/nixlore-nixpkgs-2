From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt-5/modules/qtbase.nix: add configureFlags for cross
Date: Tue, 21 Mar 2023 03:11:39 +0000
Message-ID: <220313.rc1142852549@nixpkgs.nixlore.dev>
In-Reply-To: <220313.rc1141039562@nixpkgs.nixlore.dev>
References: <220313@nixpkgs.nixlore.dev> <220313.rc1141039562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220313#discussion_r1142852549
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
> @@ -29,6 +29,9 @@
>  
>  let
>    debugSymbols = debug || developerBuild;
> +  qtPlatform = plat: with plat;
> +    if isAarch64 && isLinux then "linux-arm-generic-g++"

Wow thanks for noticing. 9d0f5fd5a140c683b7a822d11c69197283782c9a
