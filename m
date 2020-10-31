From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add basic phpmyadmin implementation
Date: Sat, 31 Oct 2020 00:59:03 +0000
Message-ID: <100445.rc515436419@nixpkgs.nixlore.dev>
In-Reply-To: <100445.patch.4bbb2468870b@nixpkgs.nixlore.dev>
References: <100445@nixpkgs.nixlore.dev> <100445.patch.4bbb2468870b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100445#discussion_r515436419
X-GitHub-Login: aanderse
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

You could avoid creating all these derivations if you did [something like this](https://github.com/NixOS/nixpkgs/blob/1dc37370c489b610f8b91d7fdd40633163ffbafd/pkgs/servers/limesurvey/default.nix#L14).
