From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/krb5: cleanup, fix and RFC42-ify
Date: Sat, 09 Dec 2023 11:23:04 +0000
Message-ID: <243169.rc1421404067@nixpkgs.nixlore.dev>
In-Reply-To: <243169.rc1420875865@nixpkgs.nixlore.dev>
References: <243169@nixpkgs.nixlore.dev> <243169.rc1420875865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243169#discussion_r1421404067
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

> where the server has it's entirely own config file, and does not even use `/etc/krb5.conf` (or at least so I think, still have yet to verify it properly).

The server loads both krb5.conf and kdc.conf. Right now the server module only puts ACLs in kdc.conf but it's recommended to also store stuff such as [kdcdefaults] which you have to put in krb5.conf via this module right now.
