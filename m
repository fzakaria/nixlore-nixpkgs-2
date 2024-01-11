From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/krb5: cleanup, fix and RFC42-ify
Date: Thu, 11 Jan 2024 17:02:24 +0000
Message-ID: <243169.rc1449151888@nixpkgs.nixlore.dev>
In-Reply-To: <243169.rc1446668118@nixpkgs.nixlore.dev>
References: <243169@nixpkgs.nixlore.dev> <243169.rc1446668118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243169#discussion_r1449151888
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/krb5/default.nix b/nixos/modules/security/krb5/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +      systemPackages = [ cfg.package ];
> +      etc."krb5.conf".source = format.generate "krb5.conf" cfg.settings;
> +    };
> +  };
> +
> +  meta.maintainers = builtins.attrValues {
> +    inherit (lib.maintainers) dblsaiko h7x4;
> +  };

> RFC110 when

Even if that lands, we cannot use it right away in nixpkgs and backporting language features to older releases does not really conform with semver.

---

IMO I think we should prioritize human readable code over machine readable one especially for complex code unless there are major downsides like significant performance costs.
