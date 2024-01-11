From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/krb5: cleanup, fix and RFC42-ify
Date: Thu, 11 Jan 2024 15:40:31 +0000
Message-ID: <243169.rc1449046762@nixpkgs.nixlore.dev>
In-Reply-To: <243169.rc1446668118@nixpkgs.nixlore.dev>
References: <243169@nixpkgs.nixlore.dev> <243169.rc1446668118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243169#discussion_r1449046762
X-GitHub-Login: pbsds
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

Until we pin down a clear and rigid style guide I believe allowing people to experiment is rather valuable. Different ecosystems in nixpkgs have (or at least used to have) differing styles after all.
I'll raise at times a brow during review, but in this case the improved LSP support is rather nice.
