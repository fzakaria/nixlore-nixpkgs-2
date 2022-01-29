From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/thelounge: add ensureUsers option
Date: Sat, 29 Jan 2022 23:56:25 +0000
Message-ID: <156796.rc795105925@nixpkgs.nixlore.dev>
In-Reply-To: <156796.rc795104925@nixpkgs.nixlore.dev>
References: <156796@nixpkgs.nixlore.dev> <156796.rc795104925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156796#discussion_r795105925
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/thelounge.nix b/nixos/modules/services/networking/thelounge.nix
> @@ -88,7 +138,25 @@ in
> [...]
> +
> +        ${concatStrings (mapAttrsToList (user: options:
> +          let
> +            path = "${dataDir}/users/${user}.json";
> +          in
> +          ''
> +            if [ ! -e ${path} ]; then
> +              ${pkgs.jq}/bin/jq --null-input --arg password ${if options.hashedPassword != null then escapeShellArg options.hashedPassword else "\"$(<${escapeShellArg options.hashedPasswordFile})\""} \

Good catch, thanks!
