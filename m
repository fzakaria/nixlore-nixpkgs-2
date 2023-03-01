From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: Split into tbb_2020_3 and tbb_2021_8
Date: Wed, 01 Mar 2023 07:24:38 +0000
Message-ID: <217585.rc1121263334@nixpkgs.nixlore.dev>
In-Reply-To: <217585.rc1121214533@nixpkgs.nixlore.dev>
References: <217585@nixpkgs.nixlore.dev> <217585.rc1121214533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217585#discussion_r1121263334
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tbb/2020_3.nix b/pkgs/development/libraries/tbb/2020_3.nix
> @@ -0,0 +1,104 @@
> [...]
> +      expressing parallelism in a C++ program. It is a library that helps you
> +      take advantage of multi-core processor performance without having to be a
> +      threading expert. Intel TBB is not just a threads-replacement library. It
> +      represents a higher-level, task-based parallelism that abstracts platform
> +      details and threading mechanisms for scalability and performance.
> +    '';
> +    platforms = platforms.unix;
> +    maintainers = with maintainers; [ thoughtpolice tmarkus ];

> this was suggested by @SuperSandro2000 in
https://github.com/NixOS/nixpkgs/pull/214762#discussion_r1111990017

The suggestion makes sense for 2021.8 as it uses `cmake` in it's `nativeBuildInputs`. One of it's non-trivial side-effects is to import `setup-hook.sh` into every builder that uses it: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/build-managers/cmake/setup-hook.sh#L128-L131. There it enables parallelism by default:

```bash
    if ! [[ -v enableParallelBuilding ]]; then
        enableParallelBuilding=1
        echo "cmake: enabled parallel building"
    fi
```

But `2020.3` does not use `cmake` and uses plain `make`. I think it's still needed for `2020.3`.
