From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/krb5: cleanup, fix and RFC42-ify
Date: Tue, 09 Jan 2024 22:01:12 +0000
Message-ID: <243169.rc1446665127@nixpkgs.nixlore.dev>
In-Reply-To: <243169.patch.5ee94c017070@nixpkgs.nixlore.dev>
References: <243169@nixpkgs.nixlore.dev> <243169.patch.5ee94c017070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243169#discussion_r1446665127
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/krb5/default.nix b/nixos/modules/security/krb5/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +    (mkRemovedOptionModuleCfg "capaths")
> +    (mkRemovedOptionModuleCfg "appdefaults")
> +    (mkRemovedOptionModuleCfg "plugins")
> +    (mkRemovedOptionModuleCfg "config")
> +    (mkRemovedOptionModuleCfg "extraConfig")
> +    (mkRemovedOptionModule' "kerberos" ''
> +      The option `krb5.kerberos' has been moved to `security.krb5.package'.
> +    '')

I think these removed options these are missing:
* `defaultRealm`
* `domainRealm`
* `kdc`
* `kerberosAdminServer`
