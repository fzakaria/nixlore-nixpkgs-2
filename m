From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] shattered-pixel-dungeon: add some mods/forks
Date: Fri, 27 Oct 2023 11:06:11 +0000
Message-ID: <254749.rc1374414442@nixpkgs.nixlore.dev>
In-Reply-To: <254749.rc1367971492@nixpkgs.nixlore.dev>
References: <254749@nixpkgs.nixlore.dev> <254749.rc1367971492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254749#discussion_r1374414442
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/shattered-pixel-dungeon/generic.nix b/pkgs/games/shattered-pixel-dungeon/generic.nix
> @@ -0,0 +1,137 @@
> [...]
> +    "makeDesktopItem"
> +    "copyDesktopItems"
> +  ];
> +
> +  postPatch = ''
> +    # disable gradle plugins with native code and their targets
> +    perl -i.bak1 -pe "s#(^\s*id '.+' version '.+'$)#// \1#" build.gradle
> +    perl -i.bak2 -pe "s#(.*)#// \1# if /^(buildscript|task portable|task nsis|task proguard|task tgz|task\(afterEclipseImport\)|launch4j|macAppBundle|buildRpm|buildDeb|shadowJar|robovm|git-version)/ ... /^}/" build.gradle

I guess it makes it easier to inspect the build if something goes wrong, and it takes almost no resources anyway.

I actually copied this part from another gradle package :-P
