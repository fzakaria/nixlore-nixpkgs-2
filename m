From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/fastnetmon-advanced: init
Date: Mon, 23 Oct 2023 20:03:03 +0000
Message-ID: <231065.rc1369208561@nixpkgs.nixlore.dev>
In-Reply-To: <231065.rc1368963825@nixpkgs.nixlore.dev>
References: <231065@nixpkgs.nixlore.dev> <231065.rc1368963825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231065#discussion_r1369208561
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/fastnetmon-advanced.nix b/nixos/modules/services/networking/fastnetmon-advanced.nix
> @@ -0,0 +1,193 @@
> [...]
> +
> +  config = lib.mkMerge [ (lib.mkIf cfg.enable {
> +    environment.systemPackages = with pkgs; [
> +      fastnetmon-advanced
> +    ];
> +
> +    environment.etc."fastnetmon/license.lic".source = "/var/lib/fastnetmon/license.lic";
> +    environment.etc."fastnetmon/gobgpd.conf".source = "/run/fastnetmon/gobgpd.conf";

I guess the license already applys when downloading the package so going from installing the package to using the module probably doesn't really change anything. So I'm fine leaving it as is.
