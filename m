From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nomad: init
Date: Thu, 14 Jan 2021 20:42:33 +0000
Message-ID: <105739.rc557686296@nixpkgs.nixlore.dev>
In-Reply-To: <105739.rc543385225@nixpkgs.nixlore.dev>
References: <105739@nixpkgs.nixlore.dev> <105739.rc543385225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105739#discussion_r557686296
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nomad.nix b/nixos/modules/services/networking/nomad.nix
> @@ -0,0 +1,74 @@
> [...]
> +        LimitNOFILE = 65536;
> +        LimitNPROC = "infinity";
> +        OOMScoreAdjust = -1000;
> +        Restart = "on-failure";
> +        RestartSec = 2;
> +        StartLimitBurst = 3;
> +        StartLimitIntervalSec = 10;
> +        StateDirectory = "nomad";

You should probably set it this way:
```
config = mkIf cfg.enable {
  services.nomad.settings = {
    data_dir = "/var/lib/nomad";
  };
};
```

@nh2 if you do that then `data_dir` will be overridden if the user puts **anything** in `settings`. By setting it the way I have mentioned it gives the sysadmin an escape hatch where they can set `services.nomad.settings.data_dir = lib.mkForce "/something/else";` if they absolutely **need** to.
