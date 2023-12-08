From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/krb5: cleanup, fix and RFC42-ify
Date: Fri, 08 Dec 2023 22:50:48 +0000
Message-ID: <243169.rc1421088567@nixpkgs.nixlore.dev>
In-Reply-To: <243169.rc1420875865@nixpkgs.nixlore.dev>
References: <243169@nixpkgs.nixlore.dev> <243169.rc1420875865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243169#discussion_r1421088567
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/krb5/default.nix b/nixos/modules/security/krb5/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +  ];
> +
> +  options = {
> +    security.krb5 = {
> +      enable = mkEnableOption (mdDoc "building krb5.conf, configuration file for Kerberos V");
> +
> +      kerberos = mkPackageOption pkgs "krb5" {
> +        example = "heimdal";

Maybe another idea: merging services.kerberos_server into this, as security.krb5.server (or .kdc)

But maybe services should stay in services.\*, as right now all services defined in security.\* is local-only services like polkit. Not sure what to do here, as I find having them together be more intuitive.
