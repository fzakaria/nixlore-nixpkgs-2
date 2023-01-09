From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] borgbackup: 1.2.2 -> 1.2.3
Date: Mon, 09 Jan 2023 03:39:18 +0000
Message-ID: <207631.rc1064266066@nixpkgs.nixlore.dev>
In-Reply-To: <207631.rc1063084143@nixpkgs.nixlore.dev>
References: <207631@nixpkgs.nixlore.dev> <207631.rc1063084143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207631#discussion_r1064266066
X-GitHub-Login: mweinelt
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

I can reproduce the issue on one of my remote builders, that does not use `tmpfs` for `/tmp`, because nix dumps pretty large things into there sometimes and doesn't always clean up after itself. It has a zfs root, that is probably the culprit.

On my desktop however I have a tmpfs and the test works there.
