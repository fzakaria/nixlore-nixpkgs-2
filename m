From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/krb5: cleanup, fix and RFC42-ify
Date: Wed, 06 Dec 2023 12:09:13 +0000
Message-ID: <243169.rc1417180947@nixpkgs.nixlore.dev>
In-Reply-To: <243169.r1767350722@nixpkgs.nixlore.dev>
References: <243169@nixpkgs.nixlore.dev> <243169.r1767350722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243169#discussion_r1417180947
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/krb5.nix b/nixos/modules/security/krb5.nix
> @@ -0,0 +1,153 @@
> [...]
> +        defaultText = literalExpression "pkgs.krb5";
> +        example = literalExpression "pkgs.heimdal";
> +        description = lib.mdDoc ''
> +          The Kerberos implementation that will be present in
> +          `environment.systemPackages` after enabling this
> +          service.
> +        '';
> +      };

The description is not accurate, as this has a wider effect when it comes to `services.kerberos_server`. I propose we just drop it, and use the default description that comes with `mkPackageOption`.

```suggestion
      kerberos = mkPackageOption pkgs "krb5" {
        example = "heimdal";
      };
```
