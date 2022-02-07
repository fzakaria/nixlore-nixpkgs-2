From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/agate: init
Date: Mon, 07 Feb 2022 00:26:30 +0000
Message-ID: <141650.rc800255589@nixpkgs.nixlore.dev>
In-Reply-To: <141650.rc795237790@nixpkgs.nixlore.dev>
References: <141650@nixpkgs.nixlore.dev> <141650.rc795237790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141650#discussion_r800255589
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/agate.nix b/nixos/modules/services/web-servers/agate.nix
> @@ -0,0 +1,153 @@
> [...]
> +    # available for generating certs by hand
> +    # it can be a bit arduous with openssl
> +    environment.systemPackages = [ cfg.package ];
> +
> +    systemd.services.agate = {
> +      description = "Agate";
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" ];

```suggestion
      after = [ "network.target" "network-online.target" ];
```
Lets use both incase network-online is disabled.
