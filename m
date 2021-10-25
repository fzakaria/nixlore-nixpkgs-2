From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libint: 2.6.0 -> 2.7.1
Date: Mon, 25 Oct 2021 13:50:09 +0000
Message-ID: <142835.rc735619853@nixpkgs.nixlore.dev>
In-Reply-To: <142835.rc735545531@nixpkgs.nixlore.dev>
References: <142835@nixpkgs.nixlore.dev> <142835.rc735545531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142835#discussion_r735619853
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libint/default.nix b/pkgs/development/libraries/libint/default.nix
> @@ -23,10 +23,11 @@ let
> [...]
>        rev = "v${version}";
> -      sha256 = "0pbc2j928jyffhdp4x5bkw68mqmx610qqhnb223vdzr0n2yj5y19";
> +      sha256 = "5nSeyT1DhFsA76Dt3dqYfhfBYD+iTl34O3lVeH6+OVw=";
>      };
>  
> -    patches = [ ./fix-paths.patch ];
> +    # Hardcoded /bin/rm instead of a simple rm
> +    patches = [ ./autotools.patch ];

Have replaced it with `substituteInPlace` on the relevant files, but now one still needs to maintain the list of files, to which this applies. I would rather not apply it to every single file by default.
