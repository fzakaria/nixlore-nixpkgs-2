From: "GabrielDougherty" <GabrielDougherty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ch9344: init at 1.9
Date: Tue, 07 Mar 2023 03:29:06 +0000
Message-ID: <219911.rc1127303611@nixpkgs.nixlore.dev>
In-Reply-To: <219911.patch.924887fec4b1@nixpkgs.nixlore.dev>
References: <219911@nixpkgs.nixlore.dev> <219911.patch.924887fec4b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219911#discussion_r1127303611
X-GitHub-Login: GabrielDougherty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ch9344/default.nix b/pkgs/os-specific/linux/ch9344/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  patches = lib.optionals (lib.versionAtLeast kernel.modDirVersion "6.1") [
> +    # https://github.com/torvalds/linux/commit/a8c11c1520347be74b02312d10ef686b01b525f1
> +    ./fix-incompatible-pointer-types.patch
> +  ];
> +
> +  sourceRoot = "${src.name}/driver";
> +  hardeningDisable = [ "pic" ];

Would be good to leave a comment saying why this was needed
