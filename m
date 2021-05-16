From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dduper: init at v0.04
Date: Sun, 16 May 2021 08:44:20 +0000
Message-ID: <123089.rc633063057@nixpkgs.nixlore.dev>
In-Reply-To: <123089.patch.ec2c8dfc2bd0@nixpkgs.nixlore.dev>
References: <123089@nixpkgs.nixlore.dev> <123089.patch.ec2c8dfc2bd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123089#discussion_r633063057
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/dduper/default.nix b/pkgs/tools/filesystems/dduper/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  buildInputs =
> +    [ btrfsProgsPatched
> +      py3
> +    ];
> +
> +  patchPhase = ''
> +    sed -i -e "s|/usr/sbin/btrfs.static|${btrfsProgsPatched}/bin/btrfs|g" ./dduper;

please use substituteInPlace instead. It prints a warning when the substitution cannot apply, instead of silently doing nothing
