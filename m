From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Zammad
Date: Wed, 02 Feb 2022 21:50:20 +0000
Message-ID: <157693.rc798041585@nixpkgs.nixlore.dev>
In-Reply-To: <157693.rc796981404@nixpkgs.nixlore.dev>
References: <157693@nixpkgs.nixlore.dev> <157693.rc796981404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157693#discussion_r798041585
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/zammad.nix b/nixos/modules/services/development/zammad.nix
> @@ -0,0 +1,217 @@
> [...]
> +  config = lib.mkIf cfg.enable {
> +
> +    networking.firewall.allowedTCPPorts = [
> +      config.services.zammad.port
> +      config.services.zammad.websocketPort
> +    ];
> +
> +    users.users.zammad = {

indeed, we messed that one up :)
