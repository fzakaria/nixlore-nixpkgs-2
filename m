From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule/vend: use upstream instead of fork
Date: Sun, 16 Aug 2020 12:12:42 +0000
Message-ID: <95487.rc471105649@nixpkgs.nixlore.dev>
In-Reply-To: <95487.rc471020877@nixpkgs.nixlore.dev>
References: <95487@nixpkgs.nixlore.dev> <95487.rc471020877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95487#discussion_r471105649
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

> the bot won't update `vendorSha256`?

It would only update the checksum of this package but not check for all `vendorSha256` in the repo.
