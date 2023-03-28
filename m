From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: update ruby package blurhash
Date: Tue, 28 Mar 2023 13:34:27 +0000
Message-ID: <223547.rc1150623030@nixpkgs.nixlore.dev>
In-Reply-To: <223547.patch.27b738188ccf@nixpkgs.nixlore.dev>
References: <223547@nixpkgs.nixlore.dev> <223547.patch.27b738188ccf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223547#discussion_r1150623030
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mastodon/source.nix b/pkgs/servers/mastodon/source.nix
> @@ -1,11 +1,16 @@
> [...]
>      sha256 = "1c0mxz45pkgmyw81z025n1ps1dkdq92337h7sd865w2fbgmzg50l";
>    };
>  in applyPatches {
>    inherit src;
> -  patches = [];
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/mastodon/mastodon/commit/61b069b20ef6977703721ae44ae8a68be6bb0992.patch";

Could you please use https://github.com/mastodon/mastodon/commit/e7b81d7d9625893b1323e12215a2a98c0f19f58f ?
It's the same commit, but the one merged into `main`, so it's easy to see in which release it got included. Makes removing it later easier.
