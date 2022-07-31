From: "keksbg" <keksbg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwarfs: init at 0.6.1
Date: Sun, 31 Jul 2022 06:50:15 +0000
Message-ID: <181723.rc933935589@nixpkgs.nixlore.dev>
In-Reply-To: <181723.rc933914363@nixpkgs.nixlore.dev>
References: <181723@nixpkgs.nixlore.dev> <181723.rc933914363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181723#discussion_r933935589
X-GitHub-Login: keksbg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/dwarfs/default.nix b/pkgs/tools/filesystems/dwarfs/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +    xz
> +    zstd
> +
> +    # folly (fsr not all dependencies?)
> +    double-conversion
> +    gflags
> +    glog
> +    jemalloc

Compiling with jemalloc as an option is currently set to be enabled by default. I'm not sure why I put jemalloc as a folly dependency, but it *is* required by dwarfs by default, unless we want to disable jemalloc or add an explicit option to choose.
