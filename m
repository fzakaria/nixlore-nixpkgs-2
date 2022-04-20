From: "cheriimoya" <cheriimoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/create_ap: add module
Date: Wed, 20 Apr 2022 14:47:38 +0000
Message-ID: <168510.rc854229587@nixpkgs.nixlore.dev>
In-Reply-To: <168510.rc853997289@nixpkgs.nixlore.dev>
References: <168510@nixpkgs.nixlore.dev> <168510.rc853997289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168510#discussion_r854229587
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/create_ap.nix b/nixos/modules/services/networking/create_ap.nix
> @@ -0,0 +1,49 @@
> [...]
> +      };
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +
> +    systemd = {
> +      packages = [ pkgs.linux-wifi-hotspot ];

please don't. the thing is, nixos can't set up the environment variables correctly if you write the systemd service "by hand" or copy it from upstream. all the settings like "description", "after" etc, can be set by using nixos options

also systemd wraps the service with coreutils and other important stuff you don't want to set by hand

```
$ systemctl cat create_ap.service # this is the "upstream" service
# /etc/systemd/system/create_ap.service
[Unit]
Description=Create AP Service
After=network.target

[Service]
Type=simple
ExecStart=/nix/store/nlps4dph77xj2yyy8n800wby286y2mjn-linux-wifi-hotspot-4.4.0/bin/create_ap --config /etc/create_ap.conf
KillSignal=SIGINT
Restart=on-failure
RestartSec=5

[Install]
WantedBy=multi-user.target


$ systemctl cat create_ap2.service # this is the service rendered by nixos
# /etc/systemd/system/create_ap2.service
[Unit]
X-Restart-Triggers=/nix/store/z4iishk2zxxpkypfgidcwm2czkpbkh60-create_ap.conf

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/g74c0in4mplc0j1vrs61mxyi09arm1y1-glibc-locales-2.34-115/lib/locale/locale-archive"
Environment="PATH=/nix/store/hgl0ydlkgs6y6hx9h7k209shw3v7z77j-coreutils-9.0/bin:/nix/store/c7062r0rh84w3v77pqwdcggrsdlvy1df-findutils-4.9.0/bin:/nix/store/bqkx3pi50phcglv0l551jhp96bq8njl0-gnugrep-3.7/bin:/nix/store/1442kn5q9ah0bhhqm99f8nr76diczqgm-gnused-4.8/bin:/nix/sto>
Environment="TZDIR=/nix/store/9l06npv9sp8avdraahzi4kqhcp607d8p-tzdata-2022a/share/zoneinfo"



ExecStart=
ExecStart=/nix/store/nlps4dph77xj2yyy8n800wby286y2mjn-linux-wifi-hotspot-4.4.0/bin/create_ap --config /nix/store/z4iishk2zxxpkypfgidcwm2czkpbkh60-create_ap.conf
```
