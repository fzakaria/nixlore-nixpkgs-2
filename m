From: "archseer" <archseer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kernel: Switch to ZSTD compression & manual-config.nix improvements
Date: Thu, 03 Dec 2020 10:32:44 +0000
Message-ID: <105777.rc535073914@nixpkgs.nixlore.dev>
In-Reply-To: <105777.rc535059637@nixpkgs.nixlore.dev>
References: <105777@nixpkgs.nixlore.dev> <105777.rc535059637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105777#discussion_r535073914
X-GitHub-Login: archseer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -114,6 +114,7 @@ let
>          done
>          sed -i Makefile -e 's|= depmod|= ${buildPackages.kmod}/bin/depmod|'
>          sed -i scripts/ld-version.sh -e "s|/usr/bin/awk|${buildPackages.gawk}/bin/awk|"
> +        sed -i scripts/bpf_helpers_doc.py  -e "s|/usr/bin/env python3|${pkgs.buildPackages.python3}/bin/python3|"

It's available under buildPackages, it seemed to work fine without it.
