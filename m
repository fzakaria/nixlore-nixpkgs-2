From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x265: fix build on aarch64
Date: Tue, 20 Oct 2020 15:54:03 +0000
Message-ID: <100807.rc508640789@nixpkgs.nixlore.dev>
In-Reply-To: <100807.patch.99e25c33f8a7@nixpkgs.nixlore.dev>
References: <100807@nixpkgs.nixlore.dev> <100807.patch.99e25c33f8a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100807#discussion_r508640789
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/x265/default.nix b/pkgs/development/libraries/x265/default.nix
> @@ -34,9 +34,13 @@ let
>      sha256 = "1jzgv2hxhcwmsdf6sbgyzm88a46dp09ll1fqj92g9vckvh9a7dsn";
>    };
>  
> +  patches = stdenv.lib.optionals stdenv.hostPlatform.isAarch64 [

patches shouldn't be conditional on a specific architecture - assuming the patch won't apply after a bump, this will lead to silent breakages.

If this patch doesn't break other arches, it should just be applied independent of architecture
