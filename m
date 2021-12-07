From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osticket: add module
Date: Tue, 07 Dec 2021 14:55:50 +0000
Message-ID: <148959.rc764074620@nixpkgs.nixlore.dev>
In-Reply-To: <148959.rc764071550@nixpkgs.nixlore.dev>
References: <148959@nixpkgs.nixlore.dev> <148959.rc764071550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148959#discussion_r764074620
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/osticket/default.nix b/nixos/modules/services/misc/osticket/default.nix
> @@ -0,0 +1,282 @@
> [...]
> +
> +      # The deploy uses git to get the version
> +      fakeGit = pkgs.writeScriptBin "git" ''
> +        #!${pkgs.stdenv.shell}
> +        echo ${version}
> +      '';
> +
> +      pkg = pkgs.stdenv.mkDerivation rec {

the derivation needs the database user etc. Without it, it won't work, and it doesn't make much sense as a stand-alone package.

That's why I thought it would be better together in the module.

I saw the same for [mediawiki](https://github.com/NixOS/nixpkgs/blob/0699530f08290f34c532beedd66046825d9756fa/nixos/modules/services/web-apps/mediawiki.nix)
