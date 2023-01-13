From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gradle: use gradle properties instead of wrapper
Date: Fri, 13 Jan 2023 10:49:47 +0000
Message-ID: <207308.rc1069237631@nixpkgs.nixlore.dev>
In-Reply-To: <207308.rc1068999645@nixpkgs.nixlore.dev>
References: <207308@nixpkgs.nixlore.dev> <207308.rc1068999645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207308#discussion_r1069237631
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
> @@ -23,104 +23,133 @@ rec {
> [...]
> +                done
> +
> +                # The scanner doesn't pick up the runtime dependency in the jar.
> +                # Manually add a reference where it will be found.
> +                mkdir $out/nix-support
> +                echo ${stdenv.cc.cc} > $out/nix-support/manual-runtime-dependencies
> +                # Gradle will refuse to start without _both_ 5 and 6 versions of ncurses.
> +                { echo "${ncurses5}"; echo "${ncurses6}"; } >> $out/nix-support/manual-runtime-dependencies

The command before can also be merged
