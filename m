From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/jitsi-meet: init
Date: Wed, 15 Jul 2020 19:34:38 +0000
Message-ID: <92468.rc455293806@nixpkgs.nixlore.dev>
In-Reply-To: <92468.rc455293035@nixpkgs.nixlore.dev>
References: <92468@nixpkgs.nixlore.dev> <92468.rc455293035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92468#discussion_r455293806
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/jicofo.nix b/nixos/modules/services/networking/jicofo.nix
> @@ -0,0 +1,151 @@
> [...]
> +      environment.JAVA_SYS_PROPS = concatStringsSep " " (mapAttrsToList (k: v: "${k}=${toString v}") jicofoProps);
> +
> +      serviceConfig = {
> +        ExecStart = ''
> +          ${pkgs.jicofo}/bin/jicofo \
> +            --host=${cfg.xmppHost} \
> +            --domain=${if cfg.xmppDomain == null then cfg.xmppHost else cfg.xmppDomain} \
> +            --secret=$(cat ${cfg.componentPasswordFile}) \

Can you explain a bit why you think this should not happen?
