From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-appservice-irc 0.26.1 -> 0.30.0
Date: Tue, 26 Oct 2021 20:57:50 +0000
Message-ID: <141189.rc736913556@nixpkgs.nixlore.dev>
In-Reply-To: <141189.rc736875450@nixpkgs.nixlore.dev>
References: <141189@nixpkgs.nixlore.dev> <141189.rc736875450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141189#discussion_r736913556
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-synapse/matrix-appservice-irc/default.nix b/pkgs/servers/matrix-synapse/matrix-appservice-irc/default.nix
> @@ -1,16 +1,23 @@
> [...]
> -
> -  packageName = with lib; concatStrings (map (entry: (concatStrings (mapAttrsToList (key: value: "${key}-${value}") entry))) (importJSON ./package.json));
> -
>    ourNodePackages = import ./node-composition.nix {
>      inherit pkgs nodejs;
>      inherit (stdenv.hostPlatform) system;
>    };
> +  version = builtins.replaceStrings [ "\n" ] [ "" ] (builtins.readFile ./REVISION);

Doing this with sed is sane.

You can either use update-source-version from common-updater-scripts or use sed.
