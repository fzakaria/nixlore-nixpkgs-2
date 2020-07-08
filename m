From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/jitsi-meet: init
Date: Wed, 08 Jul 2020 20:04:37 +0000
Message-ID: <92468.rc451794885@nixpkgs.nixlore.dev>
In-Reply-To: <92468.patch.1a5f3d133db2@nixpkgs.nixlore.dev>
References: <92468@nixpkgs.nixlore.dev> <92468.patch.1a5f3d133db2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92468#discussion_r451794885
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/jicofo.nix b/nixos/modules/services/networking/jicofo.nix
> @@ -0,0 +1,152 @@
> [...]
> +        ${pkgs.jicofo}/bin/jicofo \
> +          --host=${cfg.xmppHost} \
> +          --domain=${if cfg.xmppDomain == null then cfg.xmppHost else cfg.xmppDomain} \
> +          --secret=$(cat ${cfg.componentPasswordFile}) \
> +          --user_name=${cfg.userName} \
> +          --user_domain=${cfg.userDomain} \
> +          --user_password=$(cat ${cfg.userPasswordFile})
> +      '';

I usually dislike nitpicks (you don't have to fix it), but I'd like to point out that `ExecStart=` may be better here (since this is a single command), it's still possible to use a multiline-string for it.

Using `serviceConfig.ExecStart` has the benefit that you directly see what's happening in the service when running `systemctl cat jicofo` rather than having to `cat` a copied store-path.
