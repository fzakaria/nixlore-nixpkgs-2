From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stlink: fix stlink build for macos
Date: Sun, 08 May 2022 17:16:28 +0000
Message-ID: <172073.rc867519077@nixpkgs.nixlore.dev>
In-Reply-To: <172073.patch.49dce7182fe5@nixpkgs.nixlore.dev>
References: <172073@nixpkgs.nixlore.dev> <172073.patch.49dce7182fe5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172073#discussion_r867519077
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/stlink/default.nix b/pkgs/development/tools/misc/stlink/default.nix
> @@ -27,6 +27,11 @@ in stdenv.mkDerivation rec {
>      sha256 = "03xypffpbp4imrczbxmq69vgkr7mbp0ps9dk815br5wwlz6vgygl";
>    };
>  
> +  patches = [
> +    # https://github.com/stlink-org/stlink/commit/468b1d2daa853b975c33ab69876c486734f2c6a7
> +    ./patches/macos_security_framework.patch

I think nixpkgs prefers to `pkgs.fetchpatch` these remotely instead of adding them to the tree.
