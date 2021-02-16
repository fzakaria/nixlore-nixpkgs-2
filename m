From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macbook15-spi-driver: init at 0.1
Date: Tue, 16 Feb 2021 07:44:38 +0000
Message-ID: <113214.rc576607276@nixpkgs.nixlore.dev>
In-Reply-To: <113214.patch.116695a467ff@nixpkgs.nixlore.dev>
References: <113214@nixpkgs.nixlore.dev> <113214.patch.116695a467ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113214#discussion_r576607276
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/mbp-modules/macbook15-spi-driver/default.nix b/pkgs/os-specific/linux/mbp-modules/macbook15-spi-driver/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    owner = "hlolli";
> +    repo = "macbook15-spi-driver";
> +    rev = "86a2f37ca0d2a4729a32b636dc48f39c522dd8ad";
> +    sha256 = "1724s3y8ad14s8a0rag9jadb69j0j2vn566fzg6basx2bmfrj8gi";
> +  };
> +
> +  buildPhase = ''
> +    make -C ${kernel.dev}/lib/modules/${kernel.modDirVersion}/build \

You can do `makeFlags = [ "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build" ];` here: https://github.com/hlolli/macbook15-spi-driver/blob/86a2f37ca0d2a4729a32b636dc48f39c522dd8ad/Makefile#L9

also see `nixpkgs/pkgs/os-specific/linux/exfat/default.nix`
