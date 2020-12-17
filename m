From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: omit build id
Date: Thu, 17 Dec 2020 06:38:16 +0000
Message-ID: <106648.rc544846650@nixpkgs.nixlore.dev>
In-Reply-To: <106648.patch.bfffb512faeb@nixpkgs.nixlore.dev>
References: <106648@nixpkgs.nixlore.dev> <106648.patch.bfffb512faeb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106648#discussion_r544846650
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -113,6 +113,7 @@ let
>              sed -i "$mf" -e 's|/usr/bin/||g ; s|/bin/||g ; s|/sbin/||g'
>          done
>          sed -i Makefile -e 's|= depmod|= ${buildPackages.kmod}/bin/depmod|'
> +        sed -i Makefile -e 's|--build-id|--build-id=none|'

Would appreciate a comment here explaining what this line is for.
