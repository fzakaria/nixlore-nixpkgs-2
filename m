From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kthxbye: init at 0.15
Date: Fri, 09 Sep 2022 22:51:30 +0000
Message-ID: <190496.rc967527478@nixpkgs.nixlore.dev>
In-Reply-To: <190496.patch.5a93846946dd@nixpkgs.nixlore.dev>
References: <190496@nixpkgs.nixlore.dev> <190496.patch.5a93846946dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190496#discussion_r967527478
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/kthxbye.nix b/nixos/modules/services/monitoring/kthxbye.nix
> @@ -0,0 +1,162 @@
> [...]
> +          ${if cfg.logJSON then "-log-json" else ""} \
> +          ${if cfg.maxDuration != null then "-max-duration ${cfg.maxDuration}" else ""} \
> +          ${concatStringsSep " " cfg.extraOptions}
> +      '';
> +      serviceConfig = {
> +        Type = "simple";
> +        DynamicUser = true;
> +        Restart = "always";

```suggestion
        Restart = "on-failure";
```
