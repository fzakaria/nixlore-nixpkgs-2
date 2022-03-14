From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] logrotate: update to freeform
Date: Mon, 14 Mar 2022 23:06:22 +0000
Message-ID: <162063.rc826449540@nixpkgs.nixlore.dev>
In-Reply-To: <162063.rc826440102@nixpkgs.nixlore.dev>
References: <162063@nixpkgs.nixlore.dev> <162063.rc826440102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162063#discussion_r826449540
X-GitHub-Login: martinetd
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

(Anyway, that's unrelated to the main goal of this PR, so I'd be happy to just remove it for now and discuss it elsewhere if it's debatable)
