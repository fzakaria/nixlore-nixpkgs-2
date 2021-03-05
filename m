From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfaketime: use date from nix store
Date: Fri, 05 Mar 2021 23:04:14 +0000
Message-ID: <115212.rc588774439@nixpkgs.nixlore.dev>
In-Reply-To: <115212.patch.9e2dcd36904d@nixpkgs.nixlore.dev>
References: <115212@nixpkgs.nixlore.dev> <115212.patch.9e2dcd36904d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115212#discussion_r588774439
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libfaketime/nix-store-date.patch b/pkgs/development/libraries/libfaketime/nix-store-date.patch
> @@ -0,0 +1,29 @@
> [...]
> +--- a/src/faketime.c
> ++++ b/src/faketime.c
> +@@ -50,11 +50,7 @@
> +
> + const char version[] = "0.9.9";
> +
> +-#ifdef __APPLE__
> +-static const char *date_cmd = "gdate";

This could be replaced with a simple substituteInPlace src/faketime.c --replace '"gdate"' '"date"'.
