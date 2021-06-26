From: "c0deaddict" <c0deaddict@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nats: init
Date: Sat, 26 Jun 2021 19:35:32 +0000
Message-ID: <128189.rc659215413@nixpkgs.nixlore.dev>
In-Reply-To: <128189.rc659203878@nixpkgs.nixlore.dev>
References: <128189@nixpkgs.nixlore.dev> <128189.rc659203878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128189#discussion_r659215413
X-GitHub-Login: c0deaddict
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nats.nix b/nixos/modules/services/networking/nats.nix
> @@ -0,0 +1,174 @@
> [...]
> +
> +    users.users = mkIf (cfg.user == "nats") {
> +      nats = {
> +        description = "NATS daemon user";
> +        isSystemUser = true;
> +        group = cfg.group;
> +        home = cfg.dataDir;
> +        createHome = true;

Cool, that works!
