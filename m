From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/fastnetmon-advanced: init
Date: Mon, 23 Oct 2023 19:53:18 +0000
Message-ID: <231065.rc1369199594@nixpkgs.nixlore.dev>
In-Reply-To: <231065.rc1368963825@nixpkgs.nixlore.dev>
References: <231065@nixpkgs.nixlore.dev> <231065.rc1368963825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231065#discussion_r1369199594
X-GitHub-Login: yu-re-ka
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

But the package is already as licenses.unfree, so users are aware they are selling their souls
