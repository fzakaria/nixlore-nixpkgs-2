From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osticket: add module
Date: Fri, 06 May 2022 12:33:02 +0000
Message-ID: <148959.rc866780944@nixpkgs.nixlore.dev>
In-Reply-To: <148959.rc764838228@nixpkgs.nixlore.dev>
References: <148959@nixpkgs.nixlore.dev> <148959.rc764838228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148959#discussion_r866780944
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/osticket/default.nix b/nixos/modules/services/misc/osticket/default.nix
> @@ -0,0 +1,282 @@
> [...]
> +        recommendedTlsSettings = mkDefault true;
> +
> +        virtualHosts.${cfg.virtualHost.serverName} = mkMerge [
> +          cfg.virtualHost
> +          {
> +            root = mkForce "${pkg}/public";
> +
> +            locations = {

alas no, they were extracted by eyeball from the apache configuration files
