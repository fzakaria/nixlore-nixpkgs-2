From: "s1341" <s1341@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freeipa: init at 4.10.1
Date: Thu, 09 Mar 2023 12:39:50 +0000
Message-ID: <207115.rc1130970852@nixpkgs.nixlore.dev>
In-Reply-To: <207115.rc1129393819@nixpkgs.nixlore.dev>
References: <207115@nixpkgs.nixlore.dev> <207115.rc1129393819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207115#discussion_r1130970852
X-GitHub-Login: s1341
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

Removed. Let me know if what I did with the `mkIf` is what you had in mind.
