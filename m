From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add dataFolder option to vaultwarden service
Date: Thu, 17 Feb 2022 06:58:57 +0000
Message-ID: <159973.c1042632107@nixpkgs.nixlore.dev>
In-Reply-To: <159973@nixpkgs.nixlore.dev>
References: <159973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159973#issuecomment-1042632107
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Becuase `/bitwarden_rs`was before copied from `/var/lib/bitwarden_rs`and changing path to `/bitwarden_rs`worked, I tried then to copy to files from `/bitwarden_rs/*`to `/data/bitwarden_rs/`and rebooted:

```
[root@freshNixos:~]# cp -Ra /bitwarden_rs/* /data/bitwarden_rs/
```

After reboot, checking the status gives:

```
[root@freshNixos:~]# systemctl status vaultwarden.service 
● vaultwarden.service
     Loaded: loaded (/etc/systemd/system/vaultwarden.service; enabled; vendor preset: enabled)
     Active: active (running) since Thu 2022-02-17 07:56:37 CET; 19s ago
   Main PID: 988 (vaultwarden)
         IP: 0B in, 0B out
         IO: 0B read, 0B written
      Tasks: 8 (limit: 4686)
     Memory: 12.8M
        CPU: 144ms
     CGroup: /system.slice/vaultwarden.service
             └─988 /nix/store/vc7nfcy8i1lbxfg50hk3bwy1fr1m1nnm-vaultwarden-1.24.0/bin/vaultwarden

Feb 17 07:56:37 freshNixos vaultwarden[988]: |--------------------------------------------------------------------|
Feb 17 07:56:37 freshNixos vaultwarden[988]: | This is an *unofficial* Bitwarden implementation, DO NOT use the   |
Feb 17 07:56:37 freshNixos vaultwarden[988]: | official channels to report bugs/features, regardless of client.   |
Feb 17 07:56:37 freshNixos vaultwarden[988]: | Send usage/configuration questions or feature requests to:         |
Feb 17 07:56:37 freshNixos vaultwarden[988]: |   https://vaultwarden.discourse.group/                             |
Feb 17 07:56:37 freshNixos vaultwarden[988]: | Report suspected bugs/issues in the software itself at:            |
Feb 17 07:56:37 freshNixos vaultwarden[988]: |   https://github.com/dani-garcia/vaultwarden/issues/new            |
Feb 17 07:56:37 freshNixos vaultwarden[988]: \--------------------------------------------------------------------/
Feb 17 07:56:37 freshNixos vaultwarden[988]: [INFO] No .env file found.
Feb 17 07:56:37 freshNixos vaultwarden[988]: [2022-02-17 07:56:37.464][start][INFO] Rocket has launched from http://0.0.0.0:8222

[root@freshNixos:~]# systemctl cat vaultwarden.service 
# /etc/systemd/system/vaultwarden.service
[Unit]
After=network.target

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/ahzi8gfj34762a0yccafanspwylqj1z4-glibc-locales-2.33-108/lib/locale/locale-archive"
Environment="PATH=/nix/store/zif429zklc88pjmx102d2l9886nj48hs-openssl-1.1.1m-bin/bin:/nix/store/dj89pwrdlycn8iyn08v8znmynjz1zsi9-coreutils-9.0/bin:/nix/store/bdhm9wxl5mndc8pr5l6ab7a8pvcxi0jz-findutils-4.8.0/bin:/nix/store/hcpp0sgqrdd8g>
Environment="TZDIR=/nix/store/hym0wsdlccbvf30gp5ww7cg1pwfljy38-tzdata-2021e/share/zoneinfo"



AmbientCapabilities=CAP_NET_BIND_SERVICE
EnvironmentFile=/nix/store/8x0vmc7iigg1r8g5ygkl7qw404ssdkfv-vaultwarden.env
ExecStart=/nix/store/vc7nfcy8i1lbxfg50hk3bwy1fr1m1nnm-vaultwarden-1.24.0/bin/vaultwarden
Group=vaultwarden
LimitNOFILE=1048576
PrivateDevices=true
PrivateTmp=true
ProtectHome=true
ProtectSystem=strict
User=vaultwarden


[root@freshNixos:~]# cat /nix/store/8x0vmc7iigg1r8g5ygkl7qw404ssdkfv-vaultwarden.env
DATA_FOLDER=/data/bitwarden_rs
DOMAIN=https://bw.sjau.ch:443
ROCKET_PORT=8222
SIGNUPS_ALLOWED=true
WEB_VAULT_FOLDER=/nix/store/04q4z03l7gln8vpx765zbgnz8lyj9ljk-vaultwarden-vault-2.25.0/share/vaultwarden/vault
```

So, the problem seems to be in the file creation if not `/var/lib/bitwarden_rs` is used. I suspect that path is still somewhere else hardcoded for file creation. If you have all the created file, moving the data folder to a different location works just fine.
