From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libressl_3_2: init at 3.2.5, libressl_3_1: 3.1.4 -> 3.1.5
Date: Wed, 28 Oct 2020 20:45:54 +0000
Message-ID: <101510.rc513748844@nixpkgs.nixlore.dev>
In-Reply-To: <101510.rc513732612@nixpkgs.nixlore.dev>
References: <101510@nixpkgs.nixlore.dev> <101510.rc513732612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101510#discussion_r513748844
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14793,11 +14793,11 @@ in
>  
>    inherit (callPackages ../development/libraries/libressl { })
>      libressl_3_0

Oh, right, I missed that one in my `git grep`.

The wasm-pack issue is caused by rust-openssl explicitly rejecting unknown LibreSSL versions (see also https://github.com/sfackler/rust-openssl/issues/1278). [It looks like they don’t even support 3.2.1 yet](https://github.com/sfackler/rust-openssl/pull/1333), so it will probably be a while before rust-openssl, and by extension wasm-pack, can build with LibreSSL 3.2. But maybe it gained support for 3.1 since that line was added?

If not, maybe we can patch rust-openssl to remove the check. If I understand correctly, the reason that the author added an explicit check to reject unknown versions is because LibreSSL does not expose a stable ABI, so a version of rust-openssl built for 3.1 might break when used with 3.2. But we don’t have this problem with Nix, because using 3.2 will cause a rebuild of rust-openssl.
