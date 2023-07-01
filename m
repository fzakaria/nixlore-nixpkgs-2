From: "StillerHarpo" <StillerHarpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] nixos/flakeAutoUpgrade: init
Date: Sat, 01 Jul 2023 14:37:32 +0000
Message-ID: <229085.rc1248862302@nixpkgs.nixlore.dev>
In-Reply-To: <229085.rc1248784287@nixpkgs.nixlore.dev>
References: <229085@nixpkgs.nixlore.dev> <229085.rc1248784287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229085#discussion_r1248862302
X-GitHub-Login: StillerHarpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/flake-auto-upgrade.nix b/nixos/modules/tasks/flake-auto-upgrade.nix
> @@ -0,0 +1,306 @@
> [...]
> +          HOME = "/var/lib/${name}";
> +        }
> +      ];
> +      path =
> +        mkMerge [ (mkIf cfg.gitCrypt.enable [ pkgs.git-crypt ]) [ pkgs.git ] ];
> +      serviceConfig = mkMerge [
> +        {
> +          type = "oneshot";

That doesn't exist. Other services are using uppercase `Type`
