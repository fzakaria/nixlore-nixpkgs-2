From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/caddy: add support for reload
Date: Sat, 01 Apr 2023 04:06:06 +0000
Message-ID: <217536.rc1155052830@nixpkgs.nixlore.dev>
In-Reply-To: <217536.patch.27b7132e811a@nixpkgs.nixlore.dev>
References: <217536@nixpkgs.nixlore.dev> <217536.patch.27b7132e811a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217536#discussion_r1155052830
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
> @@ -303,13 +334,17 @@ in
>        wantedBy = [ "multi-user.target" ];
>        startLimitIntervalSec = 14400;
>        startLimitBurst = 10;
> +      reloadTriggers = optional cfg.enableReload configFile;

```suggestion
      reloadTriggers = optional cfg.enableReload cfg.configFile;
```
