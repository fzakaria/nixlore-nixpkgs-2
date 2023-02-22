From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: Split into tbb_2020_3 and tbb_2021_8
Date: Wed, 22 Feb 2023 07:48:16 +0000
Message-ID: <217585.rc1113945930@nixpkgs.nixlore.dev>
In-Reply-To: <217585.r1308661773@nixpkgs.nixlore.dev>
References: <217585@nixpkgs.nixlore.dev> <217585.r1308661773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217585#discussion_r1113945930
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tbb/2021_8.nix b/pkgs/development/libraries/tbb/2021_8.nix
> @@ -0,0 +1,58 @@
> [...]
> +    substituteInPlace test/CMakeLists.txt \
> +      --replace 'conformance_resumable_tasks' ""
> +  '';
> +
> +  meta = common.meta // {
> +    # build with gcc fails on i686-linux (32-bit)
> +    # https://github.com/oneapi-src/oneTBB/issues/1030
> +    broken = stdenv.cc.isGNU && stdenv.isx86_32;

Oh, it's a compiler bug. Those are usually not too hard to workaround once understood. I'll try to reproduce locally.
