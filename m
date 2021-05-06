From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] netdata: 1.29.3 -> 1.30.1
Date: Thu, 06 May 2021 08:10:07 +0000
Message-ID: <121724.rc627179117@nixpkgs.nixlore.dev>
In-Reply-To: <121724.rc626901930@nixpkgs.nixlore.dev>
References: <121724@nixpkgs.nixlore.dev> <121724.rc626901930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121724#discussion_r627179117
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/netdata/default.nix b/pkgs/tools/system/netdata/default.nix
> @@ -39,6 +40,11 @@ in stdenv.mkDerivation rec {
>      # required to prevent plugins from relying on /etc
>      # and /var
>      ./no-files-in-etc-and-var.patch
> +    # cgroups: fix network interfaces detection when using virsh
> +    (fetchpatch {
> +      url = "https://patch-diff.githubusercontent.com/raw/netdata/netdata/pull/11096.patch";
> +      sha256 = "0f2rd7kgbwbyq9wyn085d213ifvivnpl3qlx1gjrg42rkbi4n8jj";

This patch is already merged into master.
