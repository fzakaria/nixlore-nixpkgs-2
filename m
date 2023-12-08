From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/krb5: cleanup, fix and RFC42-ify
Date: Fri, 08 Dec 2023 18:26:18 +0000
Message-ID: <243169.rc1420875865@nixpkgs.nixlore.dev>
In-Reply-To: <243169.patch.5ee94c017070@nixpkgs.nixlore.dev>
References: <243169@nixpkgs.nixlore.dev> <243169.patch.5ee94c017070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243169#discussion_r1420875865
X-GitHub-Login: h7x4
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

It would be nice with a heads up about this.

```suggestion
        example = "heimdal";
        extraDescription = ''
          This will also be used as the package for {option}`services.kerberos_server`, if configured.
        '';
```
