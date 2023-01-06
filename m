From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gradle: use gradle properties instead of wrapper
Date: Fri, 06 Jan 2023 21:55:46 +0000
Message-ID: <207308.rc1063835976@nixpkgs.nixlore.dev>
In-Reply-To: <207308.patch.7157bd797b11@nixpkgs.nixlore.dev>
References: <207308@nixpkgs.nixlore.dev> <207308.patch.7157bd797b11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207308#discussion_r1063835976
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
> @@ -23,104 +23,133 @@ rec {
> [...]
> +
> +                # The scanner doesn't pick up the runtime dependency in the jar.
> +                # Manually add a reference where it will be found.
> +                mkdir $out/nix-support
> +                echo ${stdenv.cc.cc} > $out/nix-support/manual-runtime-dependencies
> +                # Gradle will refuse to start without _both_ 5 and 6 versions of ncurses.
> +                echo ${ncurses5} >> $out/nix-support/manual-runtime-dependencies
> +                echo ${ncurses6} >> $out/nix-support/manual-runtime-dependencies

^-- SC2129 (style): Consider using { cmd1; cmd2; } >> file instead of individual redirects.
consider executing shellcheck on each generated script
