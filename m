From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postfix: systemd sandbox
Date: Fri, 17 Jul 2020 10:59:22 +0000
Message-ID: <93305.rc456372732@nixpkgs.nixlore.dev>
In-Reply-To: <93305.rc456361106@nixpkgs.nixlore.dev>
References: <93305@nixpkgs.nixlore.dev> <93305.rc456361106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93305#discussion_r456372732
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
> @@ -719,45 +760,44 @@ in
> [...]
> -            #Finally delegate to postfix checking remain directories in /var/lib/postfix and set permissions on them
> -            ${pkgs.postfix}/bin/postfix set-permissions config_directory=/var/lib/postfix/conf
> -          '';
> +      systemd.services.prepare-postfix = {
> +        wantedBy = [ "multi-user.target" ];
> +        before = [ "postifx.service" ];
> +        serviceConfig = {
> +          ExecStart = preparePostfixScript;

Thanks, the `+` prefix looks good. I will fix my patches.
