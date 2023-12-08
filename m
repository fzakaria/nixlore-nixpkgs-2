From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/krb5: cleanup, fix and RFC42-ify
Date: Fri, 08 Dec 2023 18:05:03 +0000
Message-ID: <243169.rc1420857820@nixpkgs.nixlore.dev>
In-Reply-To: <243169.patch.5ee94c017070@nixpkgs.nixlore.dev>
References: <243169@nixpkgs.nixlore.dev> <243169.patch.5ee94c017070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243169#discussion_r1420857820
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/krb5/default.nix b/nixos/modules/security/krb5/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +  mkRemovedOptionModule' = name: reason: mkRemovedOptionModule ["krb5" name] reason;
> +  mkRemovedOptionModuleCfg = name: mkRemovedOptionModule' name ''
> +    The option `krb5.${name}' has been removed. Use
> +    `security.krb5.settings.${name}' for structured configuration.
> +  '';
> +  mkMovedOptionModule = name: mkRemovedOptionModule' name ''
> +    The option `krb5.${name}' has been moved to `security.krb5.${name}'.
> +  '';

This seems to only be used for one of the option deprecations, so maybe it would be better to just inline it?
