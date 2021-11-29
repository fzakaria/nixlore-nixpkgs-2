From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init http3 libraries
Date: Mon, 29 Nov 2021 10:11:25 +0000
Message-ID: <147359.rc758213310@nixpkgs.nixlore.dev>
In-Reply-To: <147359.rc758207358@nixpkgs.nixlore.dev>
References: <147359@nixpkgs.nixlore.dev> <147359.rc758207358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147359#discussion_r758213310
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/quictls/default.nix b/pkgs/development/libraries/quictls/default.nix
> @@ -0,0 +1,169 @@
> [...]
> +
> +assert (
> +  lib.assertMsg (!withPerl -> stdenv.hostPlatform != stdenv.buildPlatform)
> +  "withPerl should not be disabled unless cross compiling"
> +);
> +
> +stdenv.mkDerivation rec {
> +  pname = "quictls";

Not anytime soon - https://daniel.haxx.se/blog/2021/10/25/the-quic-api-openssl-will-not-provide/
