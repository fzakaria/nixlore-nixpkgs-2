From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC/WiP] Init keylime and its services
Date: Sun, 22 Oct 2023 21:28:42 +0000
Message-ID: <255540.rc1367972328@nixpkgs.nixlore.dev>
In-Reply-To: <255540.patch.8e95db81aed5@nixpkgs.nixlore.dev>
References: <255540@nixpkgs.nixlore.dev> <255540.patch.8e95db81aed5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255540#discussion_r1367972328
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/keylime.nix b/nixos/modules/services/security/keylime.nix
> @@ -0,0 +1,103 @@
> [...]
> +    {
> +      environment.etc."keylime/tenant.conf".source = "${pkgs.keylime}/etc/config/tenant.conf";
> +
> +      users.users.keylime = {
> +        description = "Keylime user";
> +        extraGroups = [ "${cfg.group}" ];
> +        isSystemUser = true;
> +      };

Please put this one behind an `mkIf` as well, same as the previous user config
