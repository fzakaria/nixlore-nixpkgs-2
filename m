From: "puetzk" <puetzk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] borgbackup: 1.2.2 -> 1.2.3
Date: Mon, 09 Jan 2023 02:53:28 +0000
Message-ID: <207631.rc1064254606@nixpkgs.nixlore.dev>
In-Reply-To: <207631.rc1063084143@nixpkgs.nixlore.dev>
References: <207631@nixpkgs.nixlore.dev> <207631.rc1063084143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207631#discussion_r1064254606
X-GitHub-Login: puetzk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/borgbackup/default.nix b/pkgs/tools/backup/borgbackup/default.nix
> @@ -7,21 +7,37 @@
> [...]
> +      hash = "sha256-NORv1XAmM39hXOz4AxbByzydZ5Zn3NbiWJeZHmLb0hI=";
> +      revert = true;
> +    })
> +    (fetchpatch {
> +      url = "https://github.com/borgbackup/borg/commit/cc0ad321dc32b78ce2f2f625ae91040fddf3fd8c.patch";
> +      hash = "sha256-kM9TfjMJkmGr3XZGB85HpcwuBJV8Y/vHEGnlDMUhKso=";
> +      revert = true;
> +    })

/run is a tmpfs, so, by process of elimination - you are probably using a kernel with different transparent hugepage settings: https://www.kernel.org/doc/html/v5.9/admin-guide/mm/transhuge.html#hugepages-in-tmpfs-shmem, as tmpfs uses the memory page size for st_blksize. Which would be one of the few things nix hasn't locked down for reproducibility...
