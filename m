From: "catap" <catap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] spidermonkey: update to 102 and fix build under macOS
Date: Fri, 01 Jul 2022 19:11:09 +0000
Message-ID: <179822.rc912200323@nixpkgs.nixlore.dev>
In-Reply-To: <179822.rc912192648@nixpkgs.nixlore.dev>
References: <179822@nixpkgs.nixlore.dev> <179822.rc912192648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179822#discussion_r912200323
X-GitHub-Login: catap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/spidermonkey/adds-Wno-deprecated-declarations-icu.patch b/pkgs/development/interpreters/spidermonkey/adds-Wno-deprecated-declarations-icu.patch
> @@ -0,0 +1,30 @@
> [...]
> +index bcb9f3b301a80..5b762827ef544 100644
> +--- a/config/external/icu/defs.mozbuild
> ++++ b/config/external/icu/defs.mozbuild
> +@@ -57,6 +57,7 @@ if CONFIG['CC_TYPE'] in ('clang', 'clang-cl'):
> +         '-Wno-tautological-unsigned-enum-zero-compare',
> +         '-Wno-unreachable-code-loop-increment',
> +         '-Wno-unreachable-code-return',
> ++        '-Wno-deprecated-declarations',

Let me double check it. Maybe it failed with different reason
