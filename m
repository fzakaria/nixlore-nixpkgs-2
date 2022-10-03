From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] armv6 fixes
Date: Mon, 03 Oct 2022 18:11:14 +0000
Message-ID: <193492.rc986085413@nixpkgs.nixlore.dev>
In-Reply-To: <193492.patch.10b75bee02bc@nixpkgs.nixlore.dev>
References: <193492@nixpkgs.nixlore.dev> <193492.patch.10b75bee02bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193492#discussion_r986085413
X-GitHub-Login: samueldr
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

Uh... We probably would want to set the feature and not look at the ambiant system during cross-compilation.

This change wouldn't "detect" neon support on an x86_64 build platform, because obviously the x86_64 system won't have neon support!

I haven't tested this fresh change, but is it that this patch works around some failure from the previous pipeline here, but not actually change the expected result?

*And even when building natively*, looking at the ambiant system is wrong! It causes different kind of issues. First is that the build farm is varied, so ambiant features differ and two different builds on different hosts will have different build configs. And then those features might be enabled outright and shipped to users with CPUs that can't do the things! (See for example the recent ncdu upgrade breakage.)
