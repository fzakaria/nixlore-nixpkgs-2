From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/netbird-server: init module
Date: Sat, 05 Aug 2023 11:49:29 +0000
Message-ID: <247118.rc1285030942@nixpkgs.nixlore.dev>
In-Reply-To: <247118@nixpkgs.nixlore.dev>
References: <247118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247118#discussion_r1285030942
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird-server.nix b/nixos/modules/services/networking/netbird-server.nix
> @@ -0,0 +1,343 @@
> [...]
> +        ''"${builtins.concatStringsSep " " val}"''
> +      else
> +        val)
> +    cfg.settings);
> +  managementFile = managementFormat.generate "config.json" cfg.managementConfig;
> +in
> +{
> +  meta.maintainers = with maintainers; [ thubrecht ];

There should be a `meta.doc`, explaining how to actually use this module. There are a lot of options and it's not clear what a working "production"-like configuration should look like. A NixOS test is also desirable.
