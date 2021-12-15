From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] systemd v250
Date: Wed, 15 Dec 2021 15:08:46 +0000
Message-ID: <150491.rc769716692@nixpkgs.nixlore.dev>
In-Reply-To: <150491.rc768707036@nixpkgs.nixlore.dev>
References: <150491@nixpkgs.nixlore.dev> <150491.rc768707036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150491#discussion_r769716692
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -157,55 +161,49 @@ stdenv.mkDerivation {
> [...]
> -    (musl-patches + "/0028-missing_syscall.h-Define-MIPS-ABI-defines-for-musl.patch")
> -
> -    # Being discussed upstream: https://lists.openembedded.org/g/openembedded-core/topic/86411771#157056
> -    ./musl.diff
> -  ]);
> +  ] ++ lib.optional stdenv.hostPlatform.isMusl (
> +    let
> +      oe-core = fetchzip {

Patches no longer apply. :(

For the last major systemd release it looks like it took OpenEmbedded about a week to catch up, so hopefully we won't be waiting too long.

But again, no need to block the PR for Musl.

(Edit: [here's the place to watch](https://lore.kernel.org/openembedded-core/?q=s%3Asystemd))
