From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: strip kernel to avoid reference cycles
Date: Tue, 16 May 2023 05:49:15 +0000
Message-ID: <228018.rc1194641743@nixpkgs.nixlore.dev>
In-Reply-To: <228018.rc1193532574@nixpkgs.nixlore.dev>
References: <228018@nixpkgs.nixlore.dev> <228018.rc1193532574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228018#discussion_r1194641743
X-GitHub-Login: ghost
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

It doesn't work there either.  I can't get this to work and I've run out of time.
