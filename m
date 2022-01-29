From: "eddyb" <eddyb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: enable ozone via $NIXOS_OZONE_WL
Date: Sat, 29 Jan 2022 21:13:44 +0000
Message-ID: <147557.c1024987490@nixpkgs.nixlore.dev>
In-Reply-To: <147557@nixpkgs.nixlore.dev>
References: <147557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147557#issuecomment-1024987490
X-GitHub-Login: eddyb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't work as intended. This syntax:
```sh
--add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--enable-features=UseOzonePlatform --ozone-platform=wayland}}"
```
checks the variables are set at build time *not* runtime. You can see this behavior if you run the build manually:
```console
$ cd $(mktemp -d)
$ nix-shell '<nixpkgs>' -A chromium --pure --run 'source $stdenv/setup; out=. sandbox=./sandbox NIXOS_OZONE_WL=1 WAYLAND_DISPLAY=1 genericBuild'

Builder called die: makeWrapper doesn't understand the arg --ozone-platform=wayland
```
And if those env vars are not set at build time (which they probably never would be), *nothing* gets appended.

I believe this needs to use the double-escaping used elsewhere:
```niix
--add-flags ${escapeShellArg (escapeShellArg commandLineArgs)}
```
in order to have a chance to work, that is.

**EDIT**: most of the above is wrong in the general case, it turns out that double-escaping is *only* needed for `chromium` because ~~it's just a wrapper package and uses `buildCommand`~~ does weird stuff idk (see https://github.com/NixOS/nixpkgs/pull/147557#issuecomment-1026150764).
