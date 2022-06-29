From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qemu-utils: remove qemu dependency
Date: Wed, 29 Jun 2022 17:13:03 +0000
Message-ID: <179138.rc910215930@nixpkgs.nixlore.dev>
In-Reply-To: <179138.rc909236395@nixpkgs.nixlore.dev>
References: <179138@nixpkgs.nixlore.dev> <179138.rc909236395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179138#discussion_r910215930
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/utils.nix b/pkgs/applications/virtualization/qemu/utils.nix
> @@ -13,6 +13,7 @@ stdenv.mkDerivation rec {
>      cp "${qemu}/bin/qemu-img" "$out/bin/qemu-img"

they're not statically linked but they don't depend on qemu neither. The only reference to the original qemu derivation is just through (what I think is) debug symbols (although I haven't been able to actually figure out what two `/nix/store/...-qemu` strings were actually used for).
