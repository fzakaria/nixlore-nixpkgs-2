From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jellyseerr: init
Date: Thu, 16 Feb 2023 14:20:53 +0000
Message-ID: <216100.rc1108539893@nixpkgs.nixlore.dev>
In-Reply-To: <216100.patch.5889d8a28413@nixpkgs.nixlore.dev>
References: <216100@nixpkgs.nixlore.dev> <216100.patch.5889d8a28413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216100#discussion_r1108539893
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jellyseerr.nix b/nixos/modules/services/misc/jellyseerr.nix
> @@ -0,0 +1,71 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +      environment.PORT = toString cfg.port;
> +      serviceConfig = {
> +        Type = "exec";
> +        StateDirectory = "jellyseerr";
> +        WorkingDirectory = "${pkgs.jellyseerr}/libexec/jellyseerr/deps/jellyseerr";
> +        DynamicUser = true;
> +        SupplementaryGroups = cfg.extraGroups;

is this *needed* to function? if jellyseer interacts with other services only via network apis it won't be, usually this kind of setting is only necessary if services share data via the filesystem.
