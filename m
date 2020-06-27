From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SuperTuxKart: Replaced some bundled libraries with system ones
Date: Sat, 27 Jun 2020 12:46:13 +0000
Message-ID: <91421.rc446523403@nixpkgs.nixlore.dev>
In-Reply-To: <91421.rc446517782@nixpkgs.nixlore.dev>
References: <91421@nixpkgs.nixlore.dev> <91421.rc446517782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91421#discussion_r446523403
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/super-tux-kart/CMakeLists-system-libs.patch b/pkgs/games/super-tux-kart/CMakeLists-system-libs.patch
> @@ -0,0 +1,32 @@
> +diff -ur a/CMakeLists.txt b/CMakeLists.txt
> +--- a/CMakeLists.txt	2020-06-24 18:36:18.000829507 +0200
> ++++ b/CMakeLists.txt	2020-06-24 18:36:15.240828648 +0200
> +@@ -161,7 +161,7 @@
> + include_directories("${PROJECT_SOURCE_DIR}/lib/bullet/src")
> + 
> + # Find system ENet library or build it if missing
> +-if((UNIX AND NOT APPLE) AND USE_SYSTEM_ENET AND NOT USE_IPV6)

libenet doesn't yet support ipv6 upstream https://github.com/lsalzman/enet/pull/109.
So I either disable ipv6 or I use the bundled libenet (which has been fixed to support ipv6).
