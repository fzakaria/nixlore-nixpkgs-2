From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] armv6 fixes
Date: Mon, 03 Oct 2022 18:37:22 +0000
Message-ID: <193492.rc986106453@nixpkgs.nixlore.dev>
In-Reply-To: <193492.rc986085413@nixpkgs.nixlore.dev>
References: <193492@nixpkgs.nixlore.dev> <193492.rc986085413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193492#discussion_r986106453
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/x265/fix-neon-detection.patch b/pkgs/development/libraries/x265/fix-neon-detection.patch
> @@ -0,0 +1,28 @@
> [...]
> +-    set(CPU_HAS_NEON 1)
> ++message(STATUS "Detecting NEON support")
> ++execute_process(COMMAND sed -n "/Features.* neon/q 1" /proc/cpuinfo
> ++                RESULT_VARIABLE CPU_HAS_NEON)
> ++if(CPU_HAS_NEON)
> ++    message(STATUS "Detecting NEON support - supported")
> ++else()
> ++    message(STATUS "Detecting NEON support - not supported" )

> We probably would want to set the feature and not look at the ambiant system during cross-compilation.

Note that this is not used when cross compiling (`-DCROSS_COMPILE_ARM=ON`).

> And even when building natively, looking at the ambiant system is wrong!

Yeah, I only made it less wrong. Before it was completely broken (`execute_process` doesn't execute a shell command but a single program): it would always find NEON support, which is very wrong if you're building on armv6.
