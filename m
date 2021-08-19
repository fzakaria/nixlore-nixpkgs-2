From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] htop: optionally enable sensors and systemd support on Linux
Date: Thu, 19 Aug 2021 18:11:04 +0000
Message-ID: <134583.rc692371141@nixpkgs.nixlore.dev>
In-Reply-To: <134583.patch.23c81659b5de@nixpkgs.nixlore.dev>
References: <134583@nixpkgs.nixlore.dev> <134583.patch.23c81659b5de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134583#discussion_r692371141
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/htop/default.nix b/pkgs/tools/system/htop/default.nix
> @@ -1,7 +1,14 @@
> [...]
> +, ncurses
> +, IOKit
> +, sensorsSupport ? stdenv.isLinux, lm_sensors
> +, systemdSupport ? stdenv.isLinux, systemd
>  }:
>  
> +with lib;
> +

lib. is so nice and cute, we don't need to use a with over the entire file.
