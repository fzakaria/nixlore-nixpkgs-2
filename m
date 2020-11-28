From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] n8n: init 0.96.0
Date: Sat, 28 Nov 2020 17:35:22 +0000
Message-ID: <98234.rc532085795@nixpkgs.nixlore.dev>
In-Reply-To: <98234.patch.903b2aa9a628@nixpkgs.nixlore.dev>
References: <98234@nixpkgs.nixlore.dev> <98234.patch.903b2aa9a628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98234#discussion_r532085795
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/n8n.nix b/nixos/modules/services/misc/n8n.nix
> @@ -0,0 +1,433 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        Type = "simple";
> +        User = cfg.user;
> +        Group = cfg.group;
> +        StateDirectory = "n8n";
> +        SyslogIdentifier = "n8n";
> +        Environment = "N8N_CONFIG_FILES=${configFile}";

Personally I prefer `systemd.services.n8n.environment.N8N_CONFIG_FILES` because it allows the user more control, but this is fine as well if you don't like my suggestion.
