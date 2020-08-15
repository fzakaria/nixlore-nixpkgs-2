From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule/vend: use upstream instead of fork
Date: Sat, 15 Aug 2020 18:20:24 +0000
Message-ID: <95487.rc471020877@nixpkgs.nixlore.dev>
In-Reply-To: <95487.patch.7624e09d2646@nixpkgs.nixlore.dev>
References: <95487@nixpkgs.nixlore.dev> <95487.patch.7624e09d2646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95487#discussion_r471020877
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vend/default.nix b/pkgs/development/tools/vend/default.nix
> @@ -1,28 +1,36 @@
> [...]
> +
> +  Do not update this package without checking that the vendorSha256
> +  hashes of packages using the `runVend` option are unchanged
> +  or updating their vendorSha256 hashes if necessary.
> +  */
> +  version = "1.0.2";
> +  # Disable the bot
> +  # nixpkgs-update: no auto update

I assume we can keep have the bot still try updating - if the patch applies cleanly. If not, manual intervention is needed anyways.
