From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] linuxPackages.bcc: fix build
Date: Sat, 18 Sep 2021 23:19:51 +0000
Message-ID: <138465.rc711653916@nixpkgs.nixlore.dev>
In-Reply-To: <138465.patch.88b8df5c21b7@nixpkgs.nixlore.dev>
References: <138465@nixpkgs.nixlore.dev> <138465.patch.88b8df5c21b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138465#discussion_r711653916
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bcc/default.nix b/pkgs/os-specific/linux/bcc/default.nix
> @@ -29,6 +29,12 @@ python.pkgs.buildPythonApplication rec {
>      # This is needed until we fix
>      # https://github.com/NixOS/nixpkgs/issues/40427
>      ./fix-deadlock-detector-import.patch
> +    # Add definition for BTF_KIND_FLOAT, added in Linux 5.14
> +    # Can be removed once linuxHeaders (used here via glibc) are bumped to 5.14+.
> +    (fetchpatch {
> +      url = "https://salsa.debian.org/debian/bpfcc/-/raw/master/debian/patches/0004-compat-defs.patch";

point to the commit id of current master instead of master, in case debian removes the patch or its content changes? (build will break with checksum, but if we can make build not break instead...)
