From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/munin: Add munin-node options `port` and `openFirewall`
Date: Fri, 21 Apr 2023 21:22:10 +0000
Message-ID: <227470.rc1174171394@nixpkgs.nixlore.dev>
In-Reply-To: <227470.patch.bd334bf13fd9@nixpkgs.nixlore.dev>
References: <227470@nixpkgs.nixlore.dev> <227470.patch.bd334bf13fd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227470#discussion_r1174171394
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/munin.nix b/nixos/modules/services/monitoring/munin.nix
> @@ -35,7 +35,7 @@ let
>      ''
>        log_level 3
>        log_file Sys::Syslog
> -      port 4949
> +      port ${toString(nodeCfg.port)}

No need for parenthesis (looks odd), just use `${toString nodeCfg.port}`.
