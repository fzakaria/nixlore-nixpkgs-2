From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/sftpgo: init, nixos/tests/sftpgo: init
Date: Mon, 01 Aug 2022 21:46:12 +0000
Message-ID: <184586.rc934943945@nixpkgs.nixlore.dev>
In-Reply-To: <184586.patch.a11c9cf7dc74@nixpkgs.nixlore.dev>
References: <184586@nixpkgs.nixlore.dev> <184586.patch.a11c9cf7dc74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184586#discussion_r934943945
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/sftpgo.nix b/nixos/modules/services/web-apps/sftpgo.nix
> @@ -0,0 +1,370 @@
> [...]
> +
> +let
> +  cfg = config.services.sftpgo;
> +  defaultUser = "sftpgo";
> +  settingsFormat = pkgs.formats.json {};
> +  configFile = settingsFormat.generate "sftpgo.json" cfg.settings;
> +  hasPrivilegedPorts = builtins.any (port: port > 0 && port < 1024) (
> +    builtins.catAttrs "port" (cfg.settings.httpd.bindings

If there are lib counterparts for builtins those functions should be used
