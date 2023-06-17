From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] buildFlutterApplication: Wrap buildDartApplication
Date: Sat, 17 Jun 2023 12:27:17 +0000
Message-ID: <231483.rc1233035378@nixpkgs.nixlore.dev>
In-Reply-To: <231483.rc1199213531@nixpkgs.nixlore.dev>
References: <231483@nixpkgs.nixlore.dev> <231483.rc1199213531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231483#discussion_r1233035378
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/flutter/default.nix b/pkgs/build-support/flutter/default.nix
> @@ -29,131 +17,54 @@ let
> [...]
> -        fi
> -      done
> +    mkdir -p $out/bin
> +    mv $built $out/app
> 
> -      runHook postInstall
> -    '';
> +    for f in $(find $out/app -iname "*.desktop" -type f); do

I think the desktop file search is alright, though I'm not sure why it's there to begin with.

As for the main binary search, determining the name of the executable in advance is non-trivial. We could use the `depsListFile` to find the `root` package, but this would involve a linear search and be quite inefficient. We could parse the `pubspec.yaml`, but this would require a YAML parser to be added to the build closure. I don't think it's very likely for this `find` invocation to go wrong, as I've never seen a case where other files are added to the `app` directory.

The third `find` cannot practically be done in another way, as the names of library files added by plugins are quite arbitrary.

@mkg20001 I have some questions:
- Why search for desktop files here? Is there a tool in the Flutter ecosystem that puts them in this location? If not, we can probably remove this in favor of `copyDesktopItems`.
- Why do the library files need to be executable?

Anyway, none of this is new in this PR, which is mainly a refactor. I think we can merge this PR first, and change the behavior in question later.
