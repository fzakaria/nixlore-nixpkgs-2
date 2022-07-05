From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: Add patch to fix 9p support on Darwin
Date: Tue, 05 Jul 2022 12:22:40 +0000
Message-ID: <180221.rc913734538@nixpkgs.nixlore.dev>
In-Reply-To: <180221.patch.b0bffdd36fc2@nixpkgs.nixlore.dev>
References: <180221@nixpkgs.nixlore.dev> <180221.patch.b0bffdd36fc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180221#discussion_r913734538
X-GitHub-Login: SuperSandro2000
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

Please make this unconditional
