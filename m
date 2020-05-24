From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack: Return a dummy derivation on unsupported platforms
Date: Sun, 24 May 2020 10:28:14 +0000
Message-ID: <88727.rc429621787@nixpkgs.nixlore.dev>
In-Reply-To: <88727.rc429585139@nixpkgs.nixlore.dev>
References: <88727@nixpkgs.nixlore.dev> <88727.rc429585139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88727#discussion_r429621787
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/slack/default.nix b/pkgs/applications/networking/instant-messengers/slack/default.nix
> @@ -161,6 +162,18 @@ let
> [...]
> +    >&2 echo "There is no Slack derivation for system ${system}"
> +    exit 1
> +  '';
> +
> +in {
> +  x86_64-darwin = darwin;
> +  x86_64-linux = linux;
> +}.${system} or dummyDerivation

I wouldn't say its inconsistent with how other derivations handle building for unsupported platforms. In addition to setting `meta.plaforms`, `throw`ing a "unsupported platform" message seems quite common:

 - pkgs/applications/graphics/unigine-valley/default.nix
 - pkgs/applications/misc/playonlinux/default.nix
 - pkgs/development/compilers/cmucl/binary.nix
 - pkgs/development/compilers/openjdk/openjfx/11.nix
 - pkgs/development/compilers/openjdk/openjfx/13.nix
 - pkgs/development/compilers/openjdk/8.nix
 - pkgs/development/compilers/sagittarius-scheme/default.nix
 - pkgs/development/libraries/xalanc/default.nix
 - pkgs/development/pharo/vm/build-vm.nix
 - pkgs/development/tools/poetry2nix/poetry2nix/pep508.nix
 - pkgs/games/steam/default.nix
 - pkgs/games/vessel/default.nix
 - pkgs/shells/powershell/default.nix
 - pkgs/tools/security/enpass/default.nix
 - pkgs/top-level/lua-packages.nix

There's even a  `x = {…}.${system} or throwSystem;` pattern used in some places:

 - pkgs/applications/blockchains/mist.nix
 - pkgs/applications/misc/simplenote/default.nix
 - pkgs/applications/networking/instant-messengers/slack/default.nix
 - pkgs/applications/networking/instant-messengers/wire-desktop/default.nix
 - pkgs/development/libraries/oracle-instantclient/default.nix
 - pkgs/development/tools/electron/3.x.nix

(including further up in the slack package code)

Building a dummy derivation, only for the purpose of it failing a build looks more hacky to me.
