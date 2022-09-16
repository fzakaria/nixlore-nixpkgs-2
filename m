From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgadmin4: 6.12 -> 6.13, add email module options
Date: Fri, 16 Sep 2022 16:18:18 +0000
Message-ID: <188575.rc973189773@nixpkgs.nixlore.dev>
In-Reply-To: <188575.patch.73f09f2145b4@nixpkgs.nixlore.dev>
References: <188575@nixpkgs.nixlore.dev> <188575.patch.73f09f2145b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188575#discussion_r973189773
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/pgadmin.nix b/nixos/modules/services/admin/pgadmin.nix
> @@ -49,6 +49,55 @@ in
> [...]
> +      useTLS = mkOption {
> +        description = lib.mdDoc "SMTP server should use TLS.";
> +        type = types.bool;
> +        default = false;
> +      };
> +      username = mkOption {
> +        description = lib.mdDoc "SMTP server username for email delivery.";
> +        type = types.str;

```suggestion
        type = types.nullOr types.str;
```
