From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] logrotate: update to freeform
Date: Mon, 14 Mar 2022 22:46:09 +0000
Message-ID: <162063.rc826440102@nixpkgs.nixlore.dev>
In-Reply-To: <162063.patch.829c611b489f@nixpkgs.nixlore.dev>
References: <162063@nixpkgs.nixlore.dev> <162063.patch.829c611b489f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162063#discussion_r826440102
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/logrotate.nix b/nixos/modules/services/logging/logrotate.nix
> @@ -172,7 +387,16 @@ in
>        serviceConfig = {
>          Restart = "no";
>          User = "root";
> -        ExecStart = "${pkgs.logrotate}/sbin/logrotate ${configFile}";
> +        ExecStart = "${pkgs.logrotate}/sbin/logrotate ${mailOption} ${cfg.configFile}";
> +      };
> +    };
> +    systemd.services.logrotate-checkconf = {

i think it would be better to move this to the `preStart` of the logrotate service

https://www.freedesktop.org/software/systemd/man/systemd.service.html#ExecStartPre=

> ExecStart= commands are only run after all ExecStartPre= commands that were not prefixed with a "-" exit successfully.
