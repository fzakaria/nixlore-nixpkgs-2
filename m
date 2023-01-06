From: "puetzk" <puetzk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] borgbackup: 1.2.2 -> 1.2.3
Date: Fri, 06 Jan 2023 04:28:28 +0000
Message-ID: <207631.rc1063084143@nixpkgs.nixlore.dev>
In-Reply-To: <207631.patch.71ab3109f28e@nixpkgs.nixlore.dev>
References: <207631@nixpkgs.nixlore.dev> <207631.patch.71ab3109f28e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207631#discussion_r1063084143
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

i.e. to revert this change using the commit from the (1.2-maint) branch rather than the similar one from 2.0.0b4

```suggestion
    (fetchpatch {
      url = "https://github.com/borgbackup/borg/commit/8ddfd94f0904449175151faed67f9640710b6454.patch";
      hash = "sha256-+6ELPrvCTb21my6WanpqbPl2Sl1oxhb/z1zpo1KbMhc=";
      revert = true;
    })
```
