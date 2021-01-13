From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nomad: init
Date: Wed, 13 Jan 2021 04:19:52 +0000
Message-ID: <105739.rc556253113@nixpkgs.nixlore.dev>
In-Reply-To: <105739.rc543385225@nixpkgs.nixlore.dev>
References: <105739@nixpkgs.nixlore.dev> <105739.rc543385225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105739#discussion_r556253113
X-GitHub-Login: nh2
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

Done.

A question though, @cpcloud:

Is what you do in https://github.com/cpcloud/nixpkgs/blob/f84c234a4f328b5c181cb9c955798cdfb5f57240/nixos/modules/services/networking/consul.nix#L7-L9 better:

```
  settings = {
    data_dir = "/var/lib/consul";
  } // cfg.settings;
in
      settings = mkOption {
        type = format.type;
        default = { };
```

or what I did with

```
      settings = mkOption {
        type = format.type;
        default = {
          data_dir = "/var/lib/nomad";
        };
```

? Does one have benefits vs the other? The `let`-bout one seems to have the drawback of not being obvious from documentation.
