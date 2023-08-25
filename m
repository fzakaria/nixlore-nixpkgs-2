From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bespokesynth: update to latest commit
Date: Fri, 25 Aug 2023 22:41:40 +0000
Message-ID: <242698.rc1306197712@nixpkgs.nixlore.dev>
In-Reply-To: <242698.rc1305782033@nixpkgs.nixlore.dev>
References: <242698@nixpkgs.nixlore.dev> <242698.rc1305782033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242698#discussion_r1306197712
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/bespokesynth/default.nix b/pkgs/applications/audio/bespokesynth/default.nix
> @@ -58,28 +59,24 @@ let
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "BespokeSynth";
>      repo = pname;
> -    rev = "v${version}";
> -    sha256 = "sha256-PN0Q6/gI1PeMaF/8EZFGJdLR8JVHQZfWunAhOIQxkHw=";
> +    rev = "71134ce432dd15ae773cd49ac7c6e436d37e8a46";
> +    hash = "sha256-pEifqbzJYI0EnGRQL0a0hzNkUw4+ZE6mrMGUVngzTZY=";

It seems like most of the packages opted for `v1.2.0+unstable=2023-07-20`. I found 22 packages with this pattern, and it seems to be the version that complies the most with [semantic versioning](https://semver.org/) and its buildmetadata (otherwise, a dash indicates a pre-release, so happening **before** 1.2):
```
pkgs/tools/misc/tty-clock/default.nix
5:  version = "2.3+unstable=2021-04-07";

pkgs/tools/misc/dialogbox/default.nix
11:  version = "1.0+unstable=2020-11-16";

pkgs/applications/emulators/bsnes/higan/default.nix
25:  version = "115+unstable=2021-08-18";

pkgs/applications/emulators/emu2/default.nix
8:  version = "0.pre+unstable=2021-09-22";

pkgs/applications/graphics/gimp/plugins/default.nix
225:    version = "2.2+unstable=2021-12-03";

pkgs/applications/graphics/inkscape/extensions/applytransforms/default.nix
9:  version = "0.pre+unstable=2021-05-11";

pkgs/applications/terminal-emulators/st/siduck76-st.nix
15:  version = "0.pre+unstable=2021-08-20";

pkgs/applications/terminal-emulators/st/lukesmithxyz-st/default.nix
15:  version = "0.pre+unstable=2021-08-10";

…
```
