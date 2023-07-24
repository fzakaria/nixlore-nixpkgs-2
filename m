From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emulationstation: 2.0.1a -> 2.12.0.rp-dev
Date: Mon, 24 Jul 2023 07:22:08 +0000
Message-ID: <245067.rc1271850423@nixpkgs.nixlore.dev>
In-Reply-To: <245067.rc1271547125@nixpkgs.nixlore.dev>
References: <245067@nixpkgs.nixlore.dev> <245067.rc1271547125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245067#discussion_r1271850423
X-GitHub-Login: tfc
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

They build `pugixml` themselves in a subdirectory themselves instead of using a package, arguing in the docs that this lib is not usually available as a package on the different distros.

I can try upstream that, but i think this will take some more time because that kicks off another situation where people have been doing things like this for years and then a nixer comes out from nothing and nixplains that this is wrong.
