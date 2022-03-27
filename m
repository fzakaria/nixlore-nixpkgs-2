From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nushell: 0.44.0 -> 0.60.0
Date: Sun, 27 Mar 2022 10:49:19 +0000
Message-ID: <165473.rc835887832@nixpkgs.nixlore.dev>
In-Reply-To: <165473.rc835845086@nixpkgs.nixlore.dev>
References: <165473@nixpkgs.nixlore.dev> <165473.rc835845086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165473#discussion_r835887832
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/default.nix b/pkgs/shells/nushell/default.nix
> @@ -1,3 +1,9 @@
> +with import <nixpkgs> {
> +  overlays = [
> +    (import (fetchTarball "https://github.com/oxalica/rust-overlay/archive/master.tar.gz"))
> +  ];
> +};

Even using another way to fetch, it would still be an import from derivation and doesn't work if you evaluate it in read-only mode.

The package does however compile with Rust 1.58, you just need to remove all the lines with `strip =` from `Cargo.toml`.
