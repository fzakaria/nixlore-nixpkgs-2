From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Thu, 15 Apr 2021 04:45:52 +0000
Message-ID: <113244.rc613752714@nixpkgs.nixlore.dev>
In-Reply-To: <113244.rc606597759@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.rc606597759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r613752714
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/builds.nix b/nixos/modules/services/misc/sourcehut/builds.nix
> @@ -0,0 +1,222 @@
> [...]
> +  lib.mkIf (cfg.enable && elem "builds" cfg.services) {
> +    users = {
> +      users = {
> +        "${user}" = {
> +          group = user;
> +          extraGroups = if cfg.builds.enableWorker then [ "docker" ] else [ ];
> +          description = "builds.sr.ht user";
> +        };

thanks
