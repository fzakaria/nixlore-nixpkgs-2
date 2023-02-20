From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Mon, 20 Feb 2023 13:52:16 +0000
Message-ID: <216245.rc1111986683@nixpkgs.nixlore.dev>
In-Reply-To: <216245.patch.beea11b99e0e@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev> <216245.patch.beea11b99e0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r1111986683
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/linux-enable-ir-emitter.nix b/nixos/modules/services/misc/linux-enable-ir-emitter.nix
> @@ -0,0 +1,52 @@
> [...]
> +      {
> +        description = "Enable the infrared emitter.";
> +
> +        script = "${getExe cfg.package} run";
> +
> +        wantedBy = targets;
> +        after = targets ++ [ "dev-${cfg.device}.device" ];
> +      };

```suggestion
    systemd.services.linux-enable-ir-emitter = {
      description = "Enable the infrared emitter.";
      script = "${getExe cfg.package} run";

      wantedBy = [
        "multi-user.target"
        "suspend.target"
        "hybrid-sleep.target"
        "hibernate.target"
        "suspend-then-hibernate.target"
      ];
      after = wantedBy ++ [ "dev-${cfg.device}.device" ];
    };
```
we could make this a bit clearer
