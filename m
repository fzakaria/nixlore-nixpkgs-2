From: "AtnNn" <AtnNn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pkgsCross.emscripten, replacing hand-crafted emscriptenPackages
Date: Thu, 06 Jul 2023 01:10:04 +0000
Message-ID: <217428.rc1253805312@nixpkgs.nixlore.dev>
In-Reply-To: <217428.rc1200866430@nixpkgs.nixlore.dev>
References: <217428@nixpkgs.nixlore.dev> <217428.rc1200866430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217428#discussion_r1253805312
X-GitHub-Login: AtnNn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/emscripten/emscripten.nix b/pkgs/development/compilers/emscripten/emscripten.nix
> @@ -0,0 +1,136 @@
> [...]
> +      libGL libal libhtml5 libstubs-debug libnoexit \
> +      libc-debug libdlmalloc libcompiler_rt libsockets \
> +      struct_info libwasmfs-debug libc++-noexcept \
> +      libc++abi-debug-noexcept
> +
> +    export EM_FROZEN_CACHE=1
> +
> +    export PYTHON=${python3}/bin/python

I was able to remove this line entirely, which should address the issue.
