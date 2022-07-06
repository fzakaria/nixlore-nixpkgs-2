From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: Add patch to fix 9p support on Darwin
Date: Wed, 06 Jul 2022 17:39:03 +0000
Message-ID: <180221.rc915100392@nixpkgs.nixlore.dev>
In-Reply-To: <180221.rc913734538@nixpkgs.nixlore.dev>
References: <180221@nixpkgs.nixlore.dev> <180221.rc913734538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180221#discussion_r915100392
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -116,7 +116,12 @@ stdenv.mkDerivation rec {
>        sha256 = "sha256-evzrN3i4ntc/AFG0C0rezQpQbWcnx74nXO+5DLErX8o=";
>      })
>    ]
> -    ++ lib.optional nixosTestRunner ./force-uid0-on-9p.patch;
> +  ++ lib.optional nixosTestRunner ./force-uid0-on-9p.patch
> +  # fix 9p on macOS host, landed in master
> +  ++ lib.optional stdenv.isDarwin (fetchpatch {

It's better to avoid conditional patches even when it doesn't affect other systems, because it means the maintainer has less combinations to test and is more likely to catch broken patches for other systems.
