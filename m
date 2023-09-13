From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtr-exporter: support specifying multiple jobs
Date: Wed, 13 Sep 2023 21:37:16 +0000
Message-ID: <254370.rc1325103701@nixpkgs.nixlore.dev>
In-Reply-To: <254370.rc1325040176@nixpkgs.nixlore.dev>
References: <254370@nixpkgs.nixlore.dev> <254370.rc1325040176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254370#discussion_r1325103701
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mtr-exporter.nix b/nixos/modules/services/networking/mtr-exporter.nix
> @@ -2,63 +2,103 @@
> [...]
>        requires = [ "network.target" ];
>        after = [ "network.target" ];
>        serviceConfig = {
> +        ExecStart = ''
> +          ${cfg.package}/bin/mtr-exporter \
> +            -mtr ${cfg.mtrPackage}/bin/mtr \
> +            -bind ${escapeShellArg cfg.address}:${toString cfg.port} \
> +            -jobs "/etc/mtr-exporter.conf"

Although to be honest I kinda like keeping the `/etc` symlink for easier discoverability.
