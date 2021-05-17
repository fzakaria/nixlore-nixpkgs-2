From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] libreswan: 3.2 -> 4.4
Date: Mon, 17 May 2021 23:46:22 +0000
Message-ID: <123254.rc633935320@nixpkgs.nixlore.dev>
In-Reply-To: <123254.patch.1e05d6d67f62@nixpkgs.nixlore.dev>
References: <123254@nixpkgs.nixlore.dev> <123254.patch.1e05d6d67f62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123254#discussion_r633935320
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/libreswan/default.nix b/pkgs/tools/networking/libreswan/default.nix
> @@ -1,101 +1,151 @@
> [...]
> +    # needed to patch shebangs
> +    python3 bash
> +  ] ++ lib.optional stdenv.isLinux libselinux;
> +
> +  patches = [
> +    # Fix compilation on aarch64, remove on next update
> +    (fetchpatch {
> +      url = "https://github.com/libreswan/libreswan/pull/438.patch";

Please fetch a commit and not a closed PR.
