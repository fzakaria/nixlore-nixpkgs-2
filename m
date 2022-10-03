From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] armv6 fixes
Date: Mon, 03 Oct 2022 18:58:14 +0000
Message-ID: <193492.rc986123063@nixpkgs.nixlore.dev>
In-Reply-To: <193492.rc986085413@nixpkgs.nixlore.dev>
References: <193492@nixpkgs.nixlore.dev> <193492.rc986085413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193492#discussion_r986123063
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

Right, so the patch is not a fix for armv6 cross-compilation, but a patch for native builds, is that it?
