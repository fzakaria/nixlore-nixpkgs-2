From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/fastnetmon-advanced: init
Date: Mon, 23 Oct 2023 17:11:30 +0000
Message-ID: <231065.rc1369001689@nixpkgs.nixlore.dev>
In-Reply-To: <231065.rc1368963825@nixpkgs.nixlore.dev>
References: <231065@nixpkgs.nixlore.dev> <231065.rc1368963825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231065#discussion_r1369001689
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

You understand correctly. We want these stateful files to be not in `/etc`.

`license.lic` is the cached fastnetmon advanced license. In fastnetmon advanced, a license is a assigned on the licensing server to an IP address. When fastnetmon advanced starts up, it attempts to obtain the license from the license server, and saves it to `/etc/fastnetmon/license.lic` which is valid for $TIME (14 days or so) until it has to obtain a renewed license. Think similar to how you would obtain TLS certificates over ACME and renew them periodically.
