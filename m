From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefly-iii: init at 5.7.18, nixos/firefly-iii: init
Date: Sun, 20 Nov 2022 01:41:55 +0000
Message-ID: <184362.c1321010839@nixpkgs.nixlore.dev>
In-Reply-To: <184362@nixpkgs.nixlore.dev>
References: <184362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184362#issuecomment-1321010839
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When `appKeyFile` isn't readable by the user `firefly-iii`, it'll fail a bit ugly in `firefly-iii-setup.service`:
```
Starting Preparation tasks for Firefly III...
Traceback (most recent call last):
File "/nix/store/zdl8b6y0j0ddx38g8q58irsl2lp6rcnm-replace-secret/bin/replace-secret", line 22, in <module>
     with open(args.secret_file) as sf, open(args.file, 'r+') as f:
PermissionError: [Errno 13] Permission denied: '/etc/nixos/secrets/firefly-iii/appkey
```
I believe this could be improved by utilizing [systemd's support for handling credentials](https://systemd.io/CREDENTIALS/) (e.g. compare https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/monitoring/grafana-agent.nix)
