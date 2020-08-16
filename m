From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule/vend: use upstream instead of fork
Date: Sun, 16 Aug 2020 12:11:33 +0000
Message-ID: <95487.rc471105524@nixpkgs.nixlore.dev>
In-Reply-To: <95487.rc471020877@nixpkgs.nixlore.dev>
References: <95487@nixpkgs.nixlore.dev> <95487.rc471020877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95487#discussion_r471105524
X-GitHub-Login: Mic92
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

Updates needs to be very carefully reviewed, i.e. commit-by-commit. Nixpkgs-review won't find breakages with fixed-input derivations. We don't want people to merge those changes if they don't understand the implications. They might do so if they see updates made by @r-ryantm 
In fact I would prefer having not to update this package unless we need the update.
