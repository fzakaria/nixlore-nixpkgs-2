From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/keycloak: Init
Date: Wed, 21 Oct 2020 09:00:34 +0000
Message-ID: <99906.rc509110433@nixpkgs.nixlore.dev>
In-Reply-To: <99906.rc500942737@nixpkgs.nixlore.dev>
References: <99906@nixpkgs.nixlore.dev> <99906.rc500942737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99906#discussion_r509110433
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/keycloak.nix b/nixos/modules/services/web-apps/keycloak.nix
> @@ -0,0 +1,441 @@
> [...]
> +          wantedBy = [ "multi-user.target" ];
> +          environment = {
> +            JBOSS_LOG_DIR = "/var/log/keycloak";
> +            JBOSS_BASE_DIR = "/var/lib/keycloak";
> +            JBOSS_MODULEPATH = "${cfg.package}/modules";
> +          };
> +          serviceConfig = {
> +            ExecStartPre = systemdPrefixScript "startPre" "+" (''

Correct.  However this will be fixed in future Systemd-versions  https://github.com/systemd/systemd/blob/master/NEWS#L320
