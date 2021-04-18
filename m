From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/trafficserver: init
Date: Sun, 18 Apr 2021 08:24:12 +0000
Message-ID: <119172.rc615362599@nixpkgs.nixlore.dev>
In-Reply-To: <119172.patch.28e608f84b99@nixpkgs.nixlore.dev>
References: <119172@nixpkgs.nixlore.dev> <119172.patch.28e608f84b99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119172#discussion_r615362599
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/trafficserver.nix b/nixos/modules/services/web-servers/trafficserver.nix
> @@ -0,0 +1,322 @@
> [...]
> +    systemd.packages = [ pkgs.trafficserver ];
> +
> +    # Traffic Server does privilege handling independently of systemd, and
> +    # therefore should be started as root
> +    systemd.services.trafficserver = {
> +      enable = true;
> +      serviceConfig = {
> +        ExecStopPost = "";

```suggestion
```
