From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postfix: systemd sandbox
Date: Fri, 17 Jul 2020 02:01:05 +0000
Message-ID: <93305.rc456176562@nixpkgs.nixlore.dev>
In-Reply-To: <93305.rc456125288@nixpkgs.nixlore.dev>
References: <93305@nixpkgs.nixlore.dev> <93305.rc456125288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93305#discussion_r456176562
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
> @@ -15,6 +15,47 @@ let
> [...]
> +
> +    mkdir -p /var/spool/mail
> +    chown root:root /var/spool/mail
> +    chmod a+rwxt /var/spool/mail
> +    ln -sf /var/spool/mail /var/
> +
> +    #Finally delegate to postfix checking remain directories in /var/lib/postfix and set permissions on them
> +    ${pkgs.postfix}/bin/postfix set-permissions config_directory=/var/lib/postfix/conf

I see.  In that case I'm not sure whether there is any benefit from running `postfix set-permission` in the sandbox.
