From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postfix: add systemd hardening directives
Date: Fri, 15 Sep 2023 20:37:33 +0000
Message-ID: <255227.rc1327767780@nixpkgs.nixlore.dev>
In-Reply-To: <255227.rc1326855307@nixpkgs.nixlore.dev>
References: <255227@nixpkgs.nixlore.dev> <255227.rc1326855307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255227#discussion_r1327767780
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
> @@ -779,6 +779,19 @@ in
> [...]
>              ExecStop = "${pkgs.postfix}/bin/postfix stop";
>              ExecReload = "${pkgs.postfix}/bin/postfix reload";
> +
> +            # Hardening
> +            PrivateTmp = true;
> +            PrivateDevices = true;
> +            ProtectSystem = "full";
> +            CapabilityBoundingSet = [ "~CAP_NET_ADMIN" "CAP_SYS_ADMIN" "CAP_SYS_BOOT" "CAP_SYS_MODULE" ];

Fixed.
