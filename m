From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osticket: add module
Date: Wed, 08 Dec 2021 12:35:17 +0000
Message-ID: <148959.rc764826127@nixpkgs.nixlore.dev>
In-Reply-To: <148959.rc764071550@nixpkgs.nixlore.dev>
References: <148959@nixpkgs.nixlore.dev> <148959.rc764071550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148959#discussion_r764826127
X-GitHub-Login: aanderse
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

In fact `mediawiki` **does** have a [package](https://github.com/NixOS/nixpkgs/blob/0699530f08290f34c532beedd66046825d9756fa/pkgs/servers/web-apps/mediawiki/default.nix). What you linked to was a bit of a wrapper around the package. You should **definitely** create a separate derivation file in the `pkgs/` tree... how else will our bots automatically update your software?
