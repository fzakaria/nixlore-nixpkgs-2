From: "kolaente" <kolaente@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Init vikunja package and module
Date: Sat, 26 Jun 2021 21:09:50 +0000
Message-ID: <126531.rc659224182@nixpkgs.nixlore.dev>
In-Reply-To: <126531.patch.08ea63831aba@nixpkgs.nixlore.dev>
References: <126531@nixpkgs.nixlore.dev> <126531.patch.08ea63831aba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126531#discussion_r659224182
X-GitHub-Login: kolaente
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/vikunja.nix b/nixos/modules/services/web-apps/vikunja.nix
> @@ -0,0 +1,167 @@
> [...]
> +      after = [ "network.target" ] ++ lib.optional usePostgresql "postgresql.service" ++ lib.optional useMysql "mysql.service";
> +      wantedBy = [ "multi-user.target" ];
> +      path = [ cfg.package-api ];
> +      restartTriggers = [ configFile ];
> +
> +      serviceConfig = {
> +        Type = "simple";
> +        DynamicUser = true;

I'm not sure if I'm understanding systemd's DynamicUser's well enough, but does this mean the service is executed with a different uid every time it starts? Because if that's the case that would break Vikunja's access to uploaded files.
