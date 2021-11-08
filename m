From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] build-support/rust: Fix sysroot for cross
Date: Mon, 08 Nov 2021 22:12:54 +0000
Message-ID: <145107.rc745132931@nixpkgs.nixlore.dev>
In-Reply-To: <145107.rc745084993@nixpkgs.nixlore.dev>
References: <145107@nixpkgs.nixlore.dev> <145107.rc745084993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145107#discussion_r745132931
X-GitHub-Login: Ericson2314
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

I actually I think it is good if it it left behind to debug of something fails.

Remember this is an ad-hoc maintainer script.
