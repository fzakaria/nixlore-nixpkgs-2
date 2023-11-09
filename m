From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gns3-server: init
Date: Thu, 09 Nov 2023 13:37:32 +0000
Message-ID: <252790.rc1388012652@nixpkgs.nixlore.dev>
In-Reply-To: <252790.rc1365377265@nixpkgs.nixlore.dev>
References: <252790@nixpkgs.nixlore.dev> <252790.rc1365377265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252790#discussion_r1388012652
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/gns3-server.nix b/nixos/modules/services/networking/gns3-server.nix
> @@ -0,0 +1,267 @@
> [...]
> +
> +      path = lib.optional (flags.enableLibvirtd) pkgs.qemu;
> +
> +      reloadTriggers = [ configFile ];
> +
> +      serviceConfig = {
> +        ConfigurationDirectory = "gns3";
> +        ConfigurationDirectoryMode = "0750";

Yes, unfortunately I need to store the gns3_server.conf configuration file into a persistent directory like /etc/gns3, because GNS3 Server uses the `--config` base path provided through as CLI argument to store others configuration files at runtime (appliances and the gns3_controller.conf configuration file).

That's why I used ConfigurationMode here, and why I cannot store gns3_server.conf in /run/gns3

EDIT: added comment in gns3-server.nix to explain that
