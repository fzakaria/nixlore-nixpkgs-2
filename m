From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] url-bot-rs: init at 0.3.1; nixos/url-bot-rs: init
Date: Sun, 29 Nov 2020 13:05:24 +0000
Message-ID: <105315.rc532207280@nixpkgs.nixlore.dev>
In-Reply-To: <105315.patch.dcb12dc314a2@nixpkgs.nixlore.dev>
References: <105315@nixpkgs.nixlore.dev> <105315.patch.dcb12dc314a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105315#discussion_r532207280
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/url-bot-rs.nix b/nixos/modules/services/networking/url-bot-rs.nix
> @@ -0,0 +1,130 @@
> [...]
> +        List of channels the bot joins on connect.
> +      '';
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    services.url-bot-rs.settings = {
> +      connection = mkDefault {

`connection = mapAttrs (name: mkDefault) {` to save some bytes?
