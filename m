From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsCross.x86_64-unknown-redox: fix evaluation of stdenv
Date: Fri, 10 Dec 2021 02:28:05 +0000
Message-ID: <149927.rc766296234@nixpkgs.nixlore.dev>
In-Reply-To: <149927.patch.1041d77cb098@nixpkgs.nixlore.dev>
References: <149927@nixpkgs.nixlore.dev> <149927.patch.1041d77cb098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149927#discussion_r766296234
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/relibc/default.nix b/pkgs/development/libraries/relibc/default.nix
> @@ -73,6 +73,6 @@ redoxRustPlatform.buildRustPackage rec {
>      description = "C Library in Rust for Redox and Linux";
>      license = licenses.mit;
>      maintainers = [ maintainers.aaronjanse ];
> -    platforms = platforms.redox;
> +    platforms = platforms.redox ++ [ "x86_64-linux" ];

Upstream claims to support aarch64-linux too
