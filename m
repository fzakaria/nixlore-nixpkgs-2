From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwarfs: init at 0.6.1
Date: Sun, 31 Jul 2022 02:11:21 +0000
Message-ID: <181723.rc933914363@nixpkgs.nixlore.dev>
In-Reply-To: <181723.patch.73570ddb89ad@nixpkgs.nixlore.dev>
References: <181723@nixpkgs.nixlore.dev> <181723.patch.73570ddb89ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181723#discussion_r933914363
X-GitHub-Login: winterqt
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

This is seemingly actually only required for dwarfs (at least by default), so ideally it would be moved to the dwarfs deps section.

My reasoning for this is that [this comment](https://github.com/mhx/dwarfs/issues/17#issuecomment-738341880) mentions that it worked fine without jemalloc (before the addition of compiling with jemalloc as an option), and after the addition the flags that make Folly use jemalloc aren't set, so I think it's safe to assume that the subset of Folly used in dwarfs doesn't require using the jemalloc APIs.
