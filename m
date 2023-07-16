From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ebusd: new package & module
Date: Sun, 16 Jul 2023 23:54:39 +0000
Message-ID: <243517.rc1264766686@nixpkgs.nixlore.dev>
In-Reply-To: <243517.patch.74969d5d0a3e@nixpkgs.nixlore.dev>
References: <243517@nixpkgs.nixlore.dev> <243517.patch.74969d5d0a3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243517#discussion_r1264766686
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/ebusd.nix b/nixos/modules/services/home-automation/ebusd.nix
> @@ -0,0 +1,276 @@
> [...]
> +
> +    systemd.services.ebusd = {
> +      description = "EBUSd Service";
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" ];
> +      serviceConfig = {
> +        ExecStart = command;
> +        DynamicUser="yes";

how about `DynamicUser=true;`

I looked into nixpkgs, and there are instances of "yes" but it's overwhelmingly set to true. I guess both works, but it would be better to uniformize.
