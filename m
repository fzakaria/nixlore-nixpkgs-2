From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freeipa: init at 4.10.1
Date: Wed, 08 Mar 2023 13:00:12 +0000
Message-ID: <207115.rc1129393819@nixpkgs.nixlore.dev>
In-Reply-To: <207115.patch.6d299334b0ca@nixpkgs.nixlore.dev>
References: <207115@nixpkgs.nixlore.dev> <207115.patch.6d299334b0ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207115#discussion_r1129393819
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/ipa.nix b/nixos/modules/security/ipa.nix
> @@ -0,0 +1,257 @@
> [...]
> +        assertion = !config.users.ldap.enable;
> +        message = "ldap must be disabled through `users.ldap.enable` for FreeIPA integration to work.";
> +      }
> +    ];
> +
> +    environment.systemPackages = with pkgs; [ krb5Full freeipa ];
> +
> +    environment.etc = mkMerge [{

this doesn't need a `mkMerge`, the one `mkIf` can just be pushed down and the surrounding `mkMerge` deleted
