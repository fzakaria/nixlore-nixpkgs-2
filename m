From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gradle: use gradle properties instead of wrapper
Date: Mon, 26 Jun 2023 16:07:16 +0000
Message-ID: <207308.rc1242432165@nixpkgs.nixlore.dev>
In-Reply-To: <207308.rc1068999645@nixpkgs.nixlore.dev>
References: <207308@nixpkgs.nixlore.dev> <207308.rc1068999645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207308#discussion_r1242432165
X-GitHub-Login: Janik-Haag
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

can you apply this change?
