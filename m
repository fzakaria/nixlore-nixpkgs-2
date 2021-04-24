From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Sat, 24 Apr 2021 22:54:25 +0000
Message-ID: <119719.rc619719856@nixpkgs.nixlore.dev>
In-Reply-To: <119719.patch.7b7f3dfbe4db@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.patch.7b7f3dfbe4db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r619719856
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/seafile.nix b/nixos/modules/services/networking/seafile.nix
> @@ -0,0 +1,276 @@
> [...]
> +        after = [ "network.target" "seaf-server.service" ];
> +        requires = [ "seaf-server.service" ];
> +        environment = {
> +          PYTHONPATH = "${pkgs.python3Packages.seahub}/thirdpart:${pkgs.python3Packages.seahub}:${penv}/${python.sitePackages}";
> +          DJANGO_SETTINGS_MODULE = "seahub.settings";
> +          CCNET_CONF_DIR = ccnetDir;
> +          SEAFILE_CONF_DIR = dataDir;
> +          SEAFILE_CENTRAL_CONF_DIR = "/etc/seafile";

see the other comment about /etc, I'd suggest collecting all seafile state into a single directory (maybe apart from the logging)
