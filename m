From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.valgrind: mark unsupported
Date: Sat, 30 Sep 2023 08:06:52 +0000
Message-ID: <257706.rc1341926580@nixpkgs.nixlore.dev>
In-Reply-To: <257706.rc1340196736@nixpkgs.nixlore.dev>
References: <257706@nixpkgs.nixlore.dev> <257706.rc1340196736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257706#discussion_r1341926580
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/valgrind/default.nix b/pkgs/development/tools/analysis/valgrind/default.nix
> @@ -131,6 +131,7 @@ stdenv.mkDerivation rec {
>      platforms = with lib.platforms; lib.intersectLists
>        (x86 ++ power ++ s390x ++ armv7 ++ aarch64 ++ mips)
>        (darwin ++ freebsd ++ illumos ++ linux);
> -    broken = stdenv.isDarwin || stdenv.hostPlatform.isStatic; # https://hydra.nixos.org/build/128521440/nixlog/2
> +    badPlatforms = [ lib.systems.inspect.platformPatterns.isStatic ];

> I suppose lib.systems.inspect.platformPatterns.isStatic is a list.

That would make badPlatforms a list of lists.
