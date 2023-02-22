From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: Split into tbb_2020_3 and tbb_2021_8
Date: Wed, 22 Feb 2023 07:44:01 +0000
Message-ID: <217585.rc1113942241@nixpkgs.nixlore.dev>
In-Reply-To: <217585.r1308661773@nixpkgs.nixlore.dev>
References: <217585@nixpkgs.nixlore.dev> <217585.r1308661773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217585#discussion_r1113942241
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tbb/2021_8.nix b/pkgs/development/libraries/tbb/2021_8.nix
> @@ -0,0 +1,58 @@
> [...]
> +  # Fix build with modern gcc
> +  # In member function 'void std::__atomic_base<_IntTp>::store(__int_type, std::memory_order) [with _ITp = bool]',
> +
> +  # Disable failing test on musl
> +  # test/conformance/conformance_resumable_tasks.cpp:37:24: error: ‘suspend’ is not a member of ‘tbb::v1::task’; did you mean ‘tbb::detail::r1::suspend’?
> +  postPatch = ''
> +    substituteInPlace cmake/compilers/GNU.cmake \
> +        --replace '-Wfatal-errors)' '-Wfatal-errors -Wno-error=stringop-overflow)'

Instead of patching the build system it's usually easier to pass extra `CFLAGS` via `cc-wrapper`:
```nix
NIX_CFLAGS_COMPILE = [ "-Wno-error=stringop-overflow" ];
```

That way you can also bring the comment why it's needed closer to definition.

`nixpkgs` has a few examples.
