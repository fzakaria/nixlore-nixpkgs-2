From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/netbird-server: init module
Date: Mon, 14 Aug 2023 08:39:25 +0000
Message-ID: <247118.rc1293167039@nixpkgs.nixlore.dev>
In-Reply-To: <247118.rc1285030942@nixpkgs.nixlore.dev>
References: <247118@nixpkgs.nixlore.dev> <247118.rc1285030942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247118#discussion_r1293167039
X-GitHub-Login: Tom-Hubrecht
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

I have added a bit of documentation and also reduced the amount of settings that the end user has to provide by default. I don't have the time right now to write a complicated test, as I believe we need to setup multiple nodes, one being an sso and try adding nodes to the network in the test and until the start of september I will be a bit busy.
