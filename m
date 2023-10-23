From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/fastnetmon-advanced: init
Date: Mon, 23 Oct 2023 18:27:32 +0000
Message-ID: <231065.rc1369092220@nixpkgs.nixlore.dev>
In-Reply-To: <231065.rc1368981511@nixpkgs.nixlore.dev>
References: <231065@nixpkgs.nixlore.dev> <231065.rc1368981511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231065#discussion_r1369092220
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/fastnetmon-advanced.nix b/nixos/modules/services/networking/fastnetmon-advanced.nix
> @@ -0,0 +1,193 @@
> [...]
> +    systemd.services.fastnetmon-setup = {
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "ferretdb.service" ];
> +      path = with pkgs; [ fastnetmon-advanced config.systemd.package ];
> +      script = ''
> +        fcli create_configuration
> +        fcli delete hostgroup global
> +        fcli import_configuration ${config_tar}

You can ignore my comment since the database only stores configuration which gets rebuild every start anyways. I was under the impression that it stores some state full data.
