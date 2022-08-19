From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: inject xdg-open into wrappers as $PATH suffix
Date: Fri, 19 Aug 2022 01:20:42 +0000
Message-ID: <181171.rc949718658@nixpkgs.nixlore.dev>
In-Reply-To: <181171.rc949692648@nixpkgs.nixlore.dev>
References: <181171@nixpkgs.nixlore.dev> <181171.rc949692648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181171#discussion_r949718658
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/mangohud/default.nix b/pkgs/tools/graphics/mangohud/default.nix
> @@ -102,7 +102,6 @@ in stdenv.mkDerivation rec {
>          glxinfo
>          gnugrep
>          gnused
> -        xdg-utils

Hmm wait, yeah the reason I hard-code these dependencies is because the library needs them, and mangohud can be enabled independently from the executable with `MANGOHUD=1`.

I think for now we should just leave this unchanged, I'll try to figure out a better solution for another PR.
