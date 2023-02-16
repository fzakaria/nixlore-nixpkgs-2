From: "camillemndn" <camillemndn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jellyseerr: init
Date: Thu, 16 Feb 2023 15:05:16 +0000
Message-ID: <216100.rc1108603948@nixpkgs.nixlore.dev>
In-Reply-To: <216100.rc1108539893@nixpkgs.nixlore.dev>
References: <216100@nixpkgs.nixlore.dev> <216100.rc1108539893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216100#discussion_r1108603948
X-GitHub-Login: camillemndn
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

You're right, I removed this and the related option!
