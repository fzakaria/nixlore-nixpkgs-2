From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] build-support/rust: Fix sysroot for cross
Date: Mon, 08 Nov 2021 20:54:19 +0000
Message-ID: <145107.rc745084993@nixpkgs.nixlore.dev>
In-Reply-To: <145107.patch.c9c3de0131c5@nixpkgs.nixlore.dev>
References: <145107@nixpkgs.nixlore.dev> <145107.patch.c9c3de0131c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145107#discussion_r745084993
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/sysroot/update-lockfile.sh b/pkgs/build-support/rust/sysroot/update-lockfile.sh
> @@ -0,0 +1,27 @@
> [...]
> +python3 "$HERE/cargo.py"
> +
> +export RUSTC_BOOTSTRAP=1
> +cargo generate-lockfile
> +
> +cp Cargo.lock "$HERE"
> +
> +rm -rf "$tempdir"

This should probably be also run when the script fails.
