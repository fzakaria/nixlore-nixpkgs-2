From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postfix: systemd sandbox
Date: Fri, 17 Jul 2020 10:32:20 +0000
Message-ID: <93305.rc456361106@nixpkgs.nixlore.dev>
In-Reply-To: <93305.patch.7b285fb877a7@nixpkgs.nixlore.dev>
References: <93305@nixpkgs.nixlore.dev> <93305.patch.7b285fb877a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93305#discussion_r456361106
X-GitHub-Login: aanderse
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

Can't you run this in the original service as an `ExecStartPre` with the `+` prefix?
