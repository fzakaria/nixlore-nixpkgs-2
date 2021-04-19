From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update public-inbox to 1.8.0 and add systemd services
Date: Mon, 19 Apr 2021 20:16:24 +0000
Message-ID: <104457.rc616148273@nixpkgs.nixlore.dev>
In-Reply-To: <104457.patch.c646d375d3a2@nixpkgs.nixlore.dev>
References: <104457@nixpkgs.nixlore.dev> <104457.patch.c646d375d3a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104457#discussion_r616148273
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/public-inbox.nix b/nixos/modules/services/mail/public-inbox.nix
> @@ -0,0 +1,569 @@
> [...]
> +          requires = [ "public-inbox-init.service" ];
> +          serviceConfig = serviceConfig "httpd" // {
> +            ExecStart = escapeShellArgs (
> +              [ "${cfg.package}/bin/public-inbox-httpd" ] ++
> +              cfg.http.args ++
> +              [ (pkgs.writeText "public-inbox.psgi" ''
> +                #!${cfg.package.fullperl} -w
> +                use strict;

This file comes from public-inbox, and had a license header attached (which was still present in my PR).   I don't think we can just remove it.
