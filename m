From: "i077" <i077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osticket: add module
Date: Tue, 07 Dec 2021 14:52:48 +0000
Message-ID: <148959.rc764071550@nixpkgs.nixlore.dev>
In-Reply-To: <148959.patch.41de34e73cc2@nixpkgs.nixlore.dev>
References: <148959@nixpkgs.nixlore.dev> <148959.patch.41de34e73cc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148959#discussion_r764071550
X-GitHub-Login: i077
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

Is there a reason you're not adding this derivation to the package set and instead putting it directly in the module?
