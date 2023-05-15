From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: strip kernel to avoid reference cycles
Date: Mon, 15 May 2023 08:51:05 +0000
Message-ID: <228018.rc1193532574@nixpkgs.nixlore.dev>
In-Reply-To: <228018.patch.2458c94c9e17@nixpkgs.nixlore.dev>
References: <228018@nixpkgs.nixlore.dev> <228018.patch.2458c94c9e17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228018#discussion_r1193532574
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -230,6 +230,8 @@ stdenv.mkDerivation ({
>      # replicated here to apply to older versions.
>      # Makes __FILE__ relative to the build directory.
>      "KCPPFLAGS=-fmacro-prefix-map=$(sourceRoot)/="
> +  ] ++ lib.optionals (kernelConf?target) [
> +    "KBUILD_IMAGE=${kernelConf.target}"

Ah yes, great.  I've been wanting to do this for a while, but haven't had a reason because (at least for aarch64) it doesn't work for the really old kernels.  For POWER/MIPS, maybe that's fine.
