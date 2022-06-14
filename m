From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiscamera: fix build, binaries and udev rules
Date: Tue, 14 Jun 2022 19:07:16 +0000
Message-ID: <177658.rc897228085@nixpkgs.nixlore.dev>
In-Reply-To: <177658.patch.7b074066b69e@nixpkgs.nixlore.dev>
References: <177658@nixpkgs.nixlore.dev> <177658.patch.7b074066b69e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177658#discussion_r897228085
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20889,7 +20889,7 @@ with pkgs;
>  
>    tinyxml-2 = callPackage ../development/libraries/tinyxml-2 { };
>  
> -  tiscamera = callPackage ../os-specific/linux/tiscamera { stdenv = gcc10StdenvCompat; };
> +  tiscamera = libsForQt5.callPackage ../os-specific/linux/tiscamera { stdenv = gcc10StdenvCompat; };

imho just pass `libsForQt5` in and get `wrapQtAppsHook` from there. Semantically, it's clearer b/c qt is a small part of this package.
