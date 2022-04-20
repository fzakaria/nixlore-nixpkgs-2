From: "cheriimoya" <cheriimoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/create_ap: add module
Date: Wed, 20 Apr 2022 15:14:12 +0000
Message-ID: <168510.rc854259974@nixpkgs.nixlore.dev>
In-Reply-To: <168510.patch.2c8c5e22eb50@nixpkgs.nixlore.dev>
References: <168510@nixpkgs.nixlore.dev> <168510.patch.2c8c5e22eb50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168510#discussion_r854259974
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/create_ap.nix b/nixos/modules/services/networking/create_ap.nix
> @@ -0,0 +1,49 @@
> [...]
> +      services.create_ap = {
> +        wantedBy = [ "multi-user.target" ];
> +        restartTriggers = [ configFile ];
> +        serviceConfig.ExecStart = [
> +          # Empty ExecStart value to override the field
> +          ""
> +          "${pkgs.linux-wifi-hotspot}/bin/create_ap --config ${configFile}"
> +        ];

```suggestion
        serviceConfig = {
          ExecStart = "${pkgs.linux-wifi-hotspot}/bin/create_ap --config ${configFile}";
          KillSignal = "SIGINT";
          Restart = "on-failure";
        };
```

i don't really see a point in dropping the current environment here
