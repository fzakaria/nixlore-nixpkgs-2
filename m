From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] util-linux: add explicit flag withPAM
Date: Tue, 07 Dec 2021 19:04:05 +0000
Message-ID: <148717.rc764284279@nixpkgs.nixlore.dev>
In-Reply-To: <148717.patch.9d10b8a3d531@nixpkgs.nixlore.dev>
References: <148717@nixpkgs.nixlore.dev> <148717.patch.9d10b8a3d531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148717#discussion_r764284279
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/util-linux/default.nix b/pkgs/os-specific/linux/util-linux/default.nix
> @@ -1,10 +1,11 @@
> [...]
> -, ncurses ? null, pam, systemd ? null
> +, ncurses ? null, pam, withPAM ? true, systemd ? null
>  , nlsSupport ? true
>  , audit ? null
>  }:
>  
> -assert stdenv.hostPlatform.isStatic -> audit != null;
> +assert withPAM -> pam != null;

Is that package used in bootstrapping? If not the input packages should not have ``? null`` and we don't need to check this.
