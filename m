From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grafana: add socket configuration option
Date: Fri, 02 Apr 2021 20:27:28 +0000
Message-ID: <117941.rc606407523@nixpkgs.nixlore.dev>
In-Reply-To: <117941.rc606398644@nixpkgs.nixlore.dev>
References: <117941@nixpkgs.nixlore.dev> <117941.rc606398644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117941#discussion_r606407523
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
> @@ -622,6 +629,8 @@ in {
>        serviceConfig = {
>          WorkingDirectory = cfg.dataDir;
>          User = "grafana";
> +        RuntimeDirectory = "grafana";

I set the default path of the unix socket in line 297 to `/run/grafana/grafana.sock` (only used if unix sockets are enabled). Of course the default could also be something like `/run/grafana.sock` when the runtime directory shouldn't be created.
