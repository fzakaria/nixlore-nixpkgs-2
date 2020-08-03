From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/gitea: update service configuration
Date: Mon, 03 Aug 2020 18:11:02 +0000
Message-ID: <94291.rc464580279@nixpkgs.nixlore.dev>
In-Reply-To: <94291.rc464395638@nixpkgs.nixlore.dev>
References: <94291@nixpkgs.nixlore.dev> <94291.rc464395638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94291#discussion_r464580279
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -162,6 +162,44 @@ in
> [...]
> +        backupDir = mkOption {
> +          type = types.str;
> +          default = "${cfg.stateDir}/dump";
> +          description = "Path to the dump files.";
> +        };
> +      };
> +
> +      ssh = {

In my case, ssh didn't work for me right away, I had to look for the reason. The `clonePort` description provides a quick fix if NAT is in use.
