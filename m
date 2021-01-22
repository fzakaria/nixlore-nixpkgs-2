From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Clean up how linux and gcc config is specified
Date: Fri, 22 Jan 2021 03:13:39 +0000
Message-ID: <107214.rc562361223@nixpkgs.nixlore.dev>
In-Reply-To: <107214.rc546452697@nixpkgs.nixlore.dev>
References: <107214@nixpkgs.nixlore.dev> <107214.rc546452697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107214#discussion_r562361223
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

it's okay for now - i think originally some of them had name in top level, and some in linux-kernel. as long as it's consistent it's fine with me.
