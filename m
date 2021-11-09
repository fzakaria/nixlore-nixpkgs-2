From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nifi: init at 1.16.0
Date: Tue, 09 Nov 2021 07:55:59 +0000
Message-ID: <143878.rc745363309@nixpkgs.nixlore.dev>
In-Reply-To: <143878.patch.d706301b0cb4@nixpkgs.nixlore.dev>
References: <143878@nixpkgs.nixlore.dev> <143878.patch.d706301b0cb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143878#discussion_r745363309
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nifi.nix b/nixos/modules/services/web-apps/nifi.nix
> @@ -0,0 +1,252 @@
> [...]
> +
> +      serviceConfig = {
> +        Type = "forking";
> +        PIDFile = "/run/nifi/nifi.pid";
> +        ExecStartPre = pkgs.writeScript "nifi-pre-start.sh" ''
> +          #!/bin/sh
> +          umask 077
> +          test -f '/var/lib/nifi/conf/authorizers.xml'                      || (cp '${cfg.package}/share/nifi/conf/authorizers.xml' '/var/lib/nifi/conf' && chmod 0640 '/var/lib/nifi/conf/authorizers.xml')

There is also a lot of repetitive code here.
