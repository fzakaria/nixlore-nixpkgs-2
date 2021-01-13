From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nomad: init
Date: Wed, 13 Jan 2021 01:35:44 +0000
Message-ID: <105739.rc556206349@nixpkgs.nixlore.dev>
In-Reply-To: <105739.patch.1f8d0d771c27@nixpkgs.nixlore.dev>
References: <105739@nixpkgs.nixlore.dev> <105739.patch.1f8d0d771c27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105739#discussion_r556206349
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nomad.nix b/nixos/modules/services/networking/nomad.nix
> @@ -0,0 +1,74 @@
> [...]
> +        KillSignal = "SIGINT";
> +        LimitNOFILE = 65536;
> +        LimitNPROC = "infinity";
> +        OOMScoreAdjust = -1000;
> +        Restart = "on-failure";
> +        RestartSec = 2;
> +        StartLimitBurst = 3;
> +        StartLimitIntervalSec = 10;

These are illegal in `serviceConfig`, they go into `unitConfig`:

```suggestion
      unitConfig = {
        StartLimitIntervalSec = 10;
        StartLimitBurst = 3;
      };
```

(don't apply this github suggestion, it will insert it in the wrong place; I used it only for a pretty diff here)
