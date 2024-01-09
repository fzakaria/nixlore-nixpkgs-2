From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/krb5: cleanup, fix and RFC42-ify
Date: Tue, 09 Jan 2024 23:17:24 +0000
Message-ID: <243169.rc1446716900@nixpkgs.nixlore.dev>
In-Reply-To: <243169.rc1446665127@nixpkgs.nixlore.dev>
References: <243169@nixpkgs.nixlore.dev> <243169.rc1446665127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243169#discussion_r1446716900
X-GitHub-Login: dblsaiko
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

These have been deprecated for seven years (since 06e15e59f950590b4005b293081823d2efaec9e5), @SuperSandro2000 suggested just removing them: https://github.com/NixOS/nixpkgs/pull/243169#discussion_r1263069529
