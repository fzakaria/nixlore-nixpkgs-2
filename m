From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emulationstation: 2.0.1a -> 2.12.0.rp-dev
Date: Mon, 24 Jul 2023 09:40:47 +0000
Message-ID: <245067.rc1272006377@nixpkgs.nixlore.dev>
In-Reply-To: <245067.rc1271547125@nixpkgs.nixlore.dev>
References: <245067@nixpkgs.nixlore.dev> <245067.rc1271547125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245067#discussion_r1272006377
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/emulationstation/default.nix b/pkgs/applications/emulators/emulationstation/default.nix
> @@ -1,34 +1,72 @@
> [...]
> -  patches = [
> -    (fetchpatch {
> -      url = "https://github.com/Aloshi/EmulationStation/commit/49ccd8fc7a7b1dfd974fc57eb13317c42842f22c.patch";
> -      sha256 = "1v5d81l7bav0k5z4vybrc3rjcysph6lkm5pcfr6m42wlz7jmjw0p";
> -    })
> -  ];
> +  patchPhase = ''
> +    substituteInPlace */src/*.cpp */src/*/*.cpp */src/*.h \

They basically "[vendored](https://stackoverflow.com/questions/26217488/what-is-vendoring)" pugixml.
In this case the term would be "gentoosplaining":

https://blogs.gentoo.org/mgorny/2021/02/19/the-modern-packagers-security-nightmare/

https://wiki.gentoo.org/wiki/Why_not_bundle_dependencies

I am a bit divided on this issue. I believe vendoring is ugly and should be removed from the minds of people that use it, but usually I would follow upstream and use their vendored code instead of import our own.

Regardless of personal opinions whether vendoring is good or bad, the package developers should be able to use the system-wide pugixml as an alternative, without recurring to such a heavy patching.

About this, have you tried to build this with their vendored code?
