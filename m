From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/keycloak: Init
Date: Wed, 07 Oct 2020 11:47:59 +0000
Message-ID: <99906.rc500947373@nixpkgs.nixlore.dev>
In-Reply-To: <99906.rc500942737@nixpkgs.nixlore.dev>
References: <99906@nixpkgs.nixlore.dev> <99906.rc500942737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99906#discussion_r500947373
X-GitHub-Login: talyz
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

Yeah, I'm working on this right now. I _think_ the only part that needs root access is the ownership reassignment and permission changes to files, but I'll narrow it down to as few commands as possible and split the script into a privileged and an unprivileged part.
