From: "eriedaberrie" <eriedaberrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: lem
Date: Mon, 17 Jun 2024 07:33:36 +0000
Message-ID: <250777.c2172513977@nixpkgs.nixlore.dev>
In-Reply-To: <250777@nixpkgs.nixlore.dev>
References: <250777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250777#issuecomment-2172513977
X-GitHub-Login: eriedaberrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> there is an issue with "SDL-SURFACE null pointer" sometimes (when calling M-x documentation-describe-bindings)

@Uthar IIRC that's a problem with SDL2_ttf packages that were built using the builtin freetype, nixpkgs no longer does as of #308379. Maybe try with the newer SDL2_ttf package and see if the problem is still there?

WRT to dependencies, IMO lem packaging is a lot simpler and more maintainable in the long run if we just use qlot in a FOD instead of trying to package every single lem dependency in nix, since qlot comes with a lockfile and is in theory reproducible. I'd been working on my own lem package (both sdl2 and ncurses) at https://github.com/eriedaberrie/my-nix-packages/blob/main/pkgs/lem/default.nix that does just that. (The package itself is very hacky and WIP, the executable launches perfectly fine and can edit basic code, although there's some problems when loading systems during runtime and trying to write to /nix/store or reading from /build that will need to get fixed.)
