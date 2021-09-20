From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Nesthub: init at 1.2.0
Date: Mon, 20 Sep 2021 04:05:33 +0000
Message-ID: <138592.rc711865382@nixpkgs.nixlore.dev>
In-Reply-To: <138592.patch.64664c9658c1@nixpkgs.nixlore.dev>
References: <138592@nixpkgs.nixlore.dev> <138592.patch.64664c9658c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138592#discussion_r711865382
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nesthub.nix b/nixos/modules/services/misc/nesthub.nix
> @@ -0,0 +1,34 @@
> [...]
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.nesthub = {
> +      description = "Nesthub Homekit bridge for Nest thermostats";
> +      serviceConfig = {
> +        ExecStart = "${pkgs.nesthub}/bin/nesthub -config ${config.services.nesthub.configPath}";

```suggestion
        ExecStart = "${pkgs.nesthub}/bin/nesthub -config ${cfg.configPath}";
```
