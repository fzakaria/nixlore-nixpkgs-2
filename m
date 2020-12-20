From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Clean up how linux and gcc config is specified
Date: Sun, 20 Dec 2020 23:34:06 +0000
Message-ID: <107214.rc546452697@nixpkgs.nixlore.dev>
In-Reply-To: <107214.patch.892998961458@nixpkgs.nixlore.dev>
References: <107214@nixpkgs.nixlore.dev> <107214.patch.892998961458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107214#discussion_r546452697
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
> @@ -293,30 +328,32 @@ rec {
> [...]
> -      ARM_BIG_LITTLE_CPUIDLE n
> -
> -      # Disable OABI to have seccomp_filter (required for systemd)
> -      # https://github.com/raspberrypi/firmware/issues/651
> -      OABI_COMPAT n
> -    '';
> +    linux-kernel = {
> +      name = "armv7l-hf-multiplatform";

This should be consistent in whether name is in linux-kernel, or not.
