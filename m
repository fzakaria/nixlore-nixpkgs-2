From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expressvpn: init at 3.25.0.13
Date: Sat, 11 Jun 2022 11:27:53 +0000
Message-ID: <175140.rc895012134@nixpkgs.nixlore.dev>
In-Reply-To: <175140.patch.feff6ddbe7b9@nixpkgs.nixlore.dev>
References: <175140@nixpkgs.nixlore.dev> <175140.patch.feff6ddbe7b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175140#discussion_r895012134
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/expressvpn.nix b/nixos/modules/services/networking/expressvpn.nix
> @@ -0,0 +1,29 @@
> [...]
> +      description = "ExpressVPN Daemon";
> +      serviceConfig = {
> +        ExecStart = "${pkgs.expressvpn}/bin/expressvpnd";
> +        Restart = "on-failure";
> +        RestartSec = 5;
> +      };
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network-online.target" ];

```suggestion
      after = [ "network.target" "network-online.target" ];
```
