From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add basic phpmyadmin implementation
Date: Sat, 31 Oct 2020 16:20:46 +0000
Message-ID: <100445.rc515512796@nixpkgs.nixlore.dev>
In-Reply-To: <100445.rc515436419@nixpkgs.nixlore.dev>
References: <100445@nixpkgs.nixlore.dev> <100445.rc515436419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100445#discussion_r515512796
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/phpmyadmin.nix b/nixos/modules/services/web-apps/phpmyadmin.nix
> @@ -0,0 +1,171 @@
> [...]
> +  inherit (lib) mapAttrs mapAttrs' mapAttrsToList nameValuePair optional optionalAttrs optionalString;
> +
> +  eachInstance = config.services.phpmyadmin;
> +  user = "phpmyadmin";
> +  group = config.services.httpd.group;
> +  stateDir = hostName: "/var/lib/phpmyadmin/${hostName}";
> +
> +  pkg = hostName: cfg: pkgs.stdenv.mkDerivation rec {

Note to myself: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/limesurvey.nix is also relevant for the requested changes.
