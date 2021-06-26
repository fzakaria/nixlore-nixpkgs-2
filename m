From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nats: init
Date: Sat, 26 Jun 2021 19:09:14 +0000
Message-ID: <128189.rc659212976@nixpkgs.nixlore.dev>
In-Reply-To: <128189.rc659203878@nixpkgs.nixlore.dev>
References: <128189@nixpkgs.nixlore.dev> <128189.rc659203878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128189#discussion_r659212976
X-GitHub-Login: aanderse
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

You still need to create the directory. I generally recommend `StateDirectory` to provision these sorts of directories. Check out this:

https://github.com/NixOS/nixpkgs/blob/b72bde7c4a1f9c9bf1a161f0c267186ce3c6483c/nixos/modules/services/misc/gitolite.nix#L26-L35

https://github.com/NixOS/nixpkgs/blob/b72bde7c4a1f9c9bf1a161f0c267186ce3c6483c/nixos/modules/services/misc/gitolite.nix#L165-L177

How does that look to you?
