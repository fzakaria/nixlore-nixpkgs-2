From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installer/cd-dvd/iso-image: avoid leaking build timestamps on non-x86
Date: Wed, 05 Jan 2022 05:26:18 +0000
Message-ID: <153409.rc778554514@nixpkgs.nixlore.dev>
In-Reply-To: <153409.rc778552250@nixpkgs.nixlore.dev>
References: <153409@nixpkgs.nixlore.dev> <153409.rc778552250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153409#discussion_r778554514
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-iso9660-image.sh b/nixos/lib/make-iso9660-image.sh
> @@ -105,6 +105,7 @@ mkdir -p $out/iso
>  # version-5 UUID's work)
>  xorriso="xorriso
>   -boot_image any gpt_disk_guid=$(uuid -v 5 daed2280-b91e-42c0-aed6-82c825ca41f3 $out | tr -d -)
> + -volume_date all_file_dates =1

The files in the ISO were mostly 1970 as they are copied from the store. The boot catalog file and root directory are 1980. I can change it to 1980 (or $SOURCE_DATE_EPOCH which `xorriso` says has value 315532800) here though if desired.
