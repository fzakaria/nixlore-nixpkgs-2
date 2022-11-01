From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spotify-unwrapped: add macOS builds
Date: Tue, 01 Nov 2022 11:29:46 +0000
Message-ID: <195473.rc1010332087@nixpkgs.nixlore.dev>
In-Reply-To: <195473.patch.3a483aee0ee3@nixpkgs.nixlore.dev>
References: <195473@nixpkgs.nixlore.dev> <195473.patch.3a483aee0ee3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195473#discussion_r1010332087
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotify/linux.nix b/pkgs/applications/audio/spotify/linux.nix
> @@ -0,0 +1,166 @@
> [...]
> +      cp meta/snap.yaml $out
> +
> +      # Work around Spotify referring to a specific minor version of
> +      # OpenSSL.
> +
> +      ln -s ${lib.getLib openssl}/lib/libssl.so $libdir/libssl.so.1.0.0
> +      ln -s ${lib.getLib openssl}/lib/libcrypto.so $libdir/libcrypto.so.1.0.0
> +      ln -s ${nspr.out}/lib/libnspr4.so $libdir/libnspr4.so

All those should use lib.getLib
