From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 15.10.2 -> 15.11.0
Date: Fri, 21 Apr 2023 11:46:52 +0000
Message-ID: <227258.c1517702131@nixpkgs.nixlore.dev>
In-Reply-To: <227258@nixpkgs.nixlore.dev>
References: <227258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227258#issuecomment-1517702131
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nginx config in the test is broken:

`nix log /nix/store/s2bzs22pmmmrra7qdch7gc03w66dvm67-vm-test-run-gitlab.drv`:
```
gitlab # [    5.148265] nginx-pre-start[1012]: nginx: [emerg] unexpected ";" in /nix/store/kvsjyv21iypr6slg96ar1r041jhdvhz0-nginx.conf:35
gitlab # [    5.148507] nginx-pre-start[1012]: nginx: configuration file /nix/store/kvsjyv21iypr6slg96ar1r041jhdvhz0-nginx.conf test failed
```

`nginx.conf`:
```
        # ...
        server {
                ;
                listen 0.0.0.0:80 ;
                ;
                listen [::0]:80 ;
                server_name localhost ;
                location / {
                        proxy_pass http://unix:/run/gitlab/gitlab-workhorse.socket;
                        include /nix/store/xf43kldpawc4dcdzrgvgmq11a3bfcv5m-nginx-recommended-proxy-headers.conf;
                }
        }
        # ...
```
