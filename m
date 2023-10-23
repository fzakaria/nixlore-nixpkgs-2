From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/fastnetmon-advanced: init
Date: Mon, 23 Oct 2023 17:08:07 +0000
Message-ID: <231065.rc1368998002@nixpkgs.nixlore.dev>
In-Reply-To: <231065.rc1368981511@nixpkgs.nixlore.dev>
References: <231065@nixpkgs.nixlore.dev> <231065.rc1368981511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231065#discussion_r1368998002
X-GitHub-Login: yu-re-ka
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

what do you mean?
