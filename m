From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpdPackages.mod_tile: Update and use cmake to build mod_tile.so and renderd
Date: Wed, 15 Mar 2023 21:36:21 +0000
Message-ID: <221357.rc1137798992@nixpkgs.nixlore.dev>
In-Reply-To: <221357.patch.40fa259b7e34@nixpkgs.nixlore.dev>
References: <221357@nixpkgs.nixlore.dev> <221357.patch.40fa259b7e34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221357#discussion_r1137798992
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/apache-modules/mod_tile/default.nix b/pkgs/servers/http/apache-modules/mod_tile/default.nix
> @@ -1,77 +1,66 @@
> [...]
> -    (fetchpatch {
> -      name = "fno-common";
> -      url = "https://github.com/openstreetmap/mod_tile/commit/a22065b8ae3c018820a5ca9bf8e2b2bb0a0bfeb4.patch";
> -      sha256 = "1ywfa14xn9aa96vx1adn1ndi29qpflca06x986bx9c5pqk761yz3";
> -    })
> +  nativeBuildInputs = [
> +    cmake
> +    gnumake

`gnumake` is already present in `stdenv`. Packages don't normally specify it and rely on `stdenv`. Can you clarify why you need it here?
