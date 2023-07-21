From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acme: add alternative option to set credentials
Date: Fri, 21 Jul 2023 10:04:36 +0000
Message-ID: <244477.c1645334061@nixpkgs.nixlore.dev>
In-Reply-To: <244477@nixpkgs.nixlore.dev>
References: <244477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244477#issuecomment-1645334061
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah I see :slightly_smiling_face:  There's a small misunderstanding here - environmentFile _can_ be owned by root:root with permissions as low as 0400. Just like credentialsFile, environmentFile is read by the systemd service manager before executing the service as the specified User=/Group=. As such it can be kept secure.

Just to double check, I made sure my secrets were owned by root:root and tested my own acme services on my server:
```
[root@web:~]# systemctl cat acme-m1cr0man.com.service | grep EnvironmentFile
EnvironmentFile=/run/secrets/acme_cloudflare_env

[root@web:~]# ls -al /run/secrets/acme_cloudflare_env 
-r-------- 1 root root 58 Jul 21 10:59 /run/secrets/acme_cloudflare_env
```
