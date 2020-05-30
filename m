From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: don't use generated luasocket
Date: Sat, 30 May 2020 12:59:11 +0000
Message-ID: <89145.c636327670@nixpkgs.nixlore.dev>
In-Reply-To: <89145@nixpkgs.nixlore.dev>
References: <89145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89145#issuecomment-636327670
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto this is not about the version being used, (I don't know why @cript0nauta chose to use the `-git` suffix), See:

https://github.com/cript0nauta/nixpkgs/blob/f9bcddfaaa50e43a9f027ac63d86383142e40015/pkgs/development/lua-modules/generated-packages.nix#L1168

https://github.com/cript0nauta/nixpkgs/blob/f9bcddfaaa50e43a9f027ac63d86383142e40015/pkgs/top-level/lua-packages.nix#L102-L109

What makes the difference is the use of `buildLuaPackage` vs `buildLuarocksPackage`. We've been through a related nightmare at https://github.com/NixOS/nixpkgs/pull/80528#discussion_r385377446 .

What I pick out of this, is the fact we are facing issues with some Luarocks modules that don't play nice with `luarocks make` and we are unable to replace their builder with an alternative, because then these modules are not detected available modules when used as deps for other Lua packages (nvim-client in the case of https://github.com/NixOS/nixpkgs/pull/80528 ).

In https://github.com/NixOS/nixpkgs/pull/85103 I proposed to write a common interface for all languages that will allow to handle the discovery of languages' modules solely via environmental variables and Nix attributes - without relying on what `luarocks install` does (as explained [here](https://github.com/NixOS/nixpkgs/pull/80528#issuecomment-596111072)).

#85103 will have to go through an RFC and all that... and unfortunately I won't have time to work on it until the summer. In the meantime, I'm adding this issue / PR to the list of issues declarative wrappers will be able to solve.
