From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnunet: use public $TMPDIR
Date: Thu, 19 Aug 2021 17:28:50 +0000
Message-ID: <134070.rc692342339@nixpkgs.nixlore.dev>
In-Reply-To: <134070.patch.59d7d726f11b@nixpkgs.nixlore.dev>
References: <134070@nixpkgs.nixlore.dev> <134070.patch.59d7d726f11b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134070#discussion_r692342339
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/gnunet.nix b/nixos/modules/services/networking/gnunet.nix
> @@ -148,17 +149,19 @@ in
> [...]
>  
> +    environment.etc."gnunet.conf".text = configFile;
> +
>      systemd.services.gnunet = {
>        description = "GNUnet";
>        after = [ "network.target" ];
>        wantedBy = [ "multi-user.target" ];
>        path = [ cfg.package pkgs.miniupnpc ];

```suggestion
      wantedBy = [ "multi-user.target" ];
      restartTriggers = [ configFile ];
      path = [ cfg.package pkgs.miniupnpc ];
```

The code in this PR is inadvertently tricky. Changes to your configuration will not impact any running services anymore. Just pop in a `restartTriggers` and you're good to go!
