From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: Always symlink nginx configuration to /etc/nginx/nginx.conf
Date: Wed, 26 Jul 2023 16:47:28 +0000
Message-ID: <164100.c1652169025@nixpkgs.nixlore.dev>
In-Reply-To: <164100@nixpkgs.nixlore.dev>
References: <164100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164100#issuecomment-1652169025
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we replace
```
restartTriggers = optionals (cfg.enableReload) [ configFile ];
```
to
```
restartTriggers = [ configFile ];
```
