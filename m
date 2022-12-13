From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/atuin: init module
Date: Tue, 13 Dec 2022 13:00:56 +0000
Message-ID: <205712.rc1047125922@nixpkgs.nixlore.dev>
In-Reply-To: <205712.patch.a935888d4523@nixpkgs.nixlore.dev>
References: <205712@nixpkgs.nixlore.dev> <205712.patch.a935888d4523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205712#discussion_r1047125922
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/atuin.nix b/nixos/modules/services/misc/atuin.nix
> @@ -0,0 +1,87 @@
> [...]
> +        ATUIN_OPEN_REGISTRATION = boolToString cfg.openRegistration;
> +        ATUIN_DB_URI = "postgresql:///atuin";
> +        ATUIN_PATH = cfg.path;
> +        ATUIN_CONFIG_DIR = "/run/atuin"; # required to start, but not used as configuration is via environment variables
> +      };
> +    };
> +
> +    networking.firewall = mkIf cfg.openFirewall {

`networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ cfg.port ]` is easier to understand
