From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add lotide, hitide and service definitions for both
Date: Thu, 24 Dec 2020 14:00:50 +0000
Message-ID: <107505.rc548538267@nixpkgs.nixlore.dev>
In-Reply-To: <107505.patch.4b6a6c8ab87e@nixpkgs.nixlore.dev>
References: <107505@nixpkgs.nixlore.dev> <107505.patch.4b6a6c8ab87e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107505#discussion_r548538267
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/hitide.nix b/nixos/modules/services/web-apps/hitide.nix
> @@ -0,0 +1,53 @@
> [...]
> +      description = "hitide Service";
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "networking.target" "lotide.service" ];
> +      serviceConfig = {
> +        Environment = [
> +          "BACKEND_HOST=${cfg.backendHost}"
> +          "PORT=${cfg.port}"
> +        ];

I prefer to use `systemd.services.<name>.environment` here instead, like so:
```
systemd.services.hitide = {
  environment = {
    BACKEND_HOST = cfg.backendHost;
    PORT = cfg.port;
  };
};
```
