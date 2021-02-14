From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pciutils: use database from hwinfo which is easier to update
Date: Sun, 14 Feb 2021 20:48:31 +0000
Message-ID: <113151.rc575862352@nixpkgs.nixlore.dev>
In-Reply-To: <113151.patch.4e54c31de06d@nixpkgs.nixlore.dev>
References: <113151@nixpkgs.nixlore.dev> <113151.patch.4e54c31de06d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113151#discussion_r575862352
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/pciutils/default.nix b/pkgs/tools/system/pciutils/default.nix
> @@ -11,10 +12,18 @@ stdenv.mkDerivation rec {
> [...]
> +  postPatch = ''
> +    # Update database with newer version from hwdata. We don't want to depend
> +    # at runtime on hwdata, however, because this would inflate the closure
> +    # size of pciutils with too much stuff which pciutils doesn't need.
> +    # See #112644 for discussion of alternative solutions.
> +    cp --reflink=auto ${hwdata}/share/hwdata/pci.ids pci.ids
> +  '';
> +

If it's done here, I don't think reflink really helps.  For it to make sense, I can imagine instead replacing `$out/share/pci.ids` during `postInstall` or something similar.
