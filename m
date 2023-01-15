From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freeipa: init at 4.10.1
Date: Sun, 15 Jan 2023 18:28:23 +0000
Message-ID: <207115.rc1070661304@nixpkgs.nixlore.dev>
In-Reply-To: <207115.patch.6d299334b0ca@nixpkgs.nixlore.dev>
References: <207115@nixpkgs.nixlore.dev> <207115.patch.6d299334b0ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207115#discussion_r1070661304
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/ipa.nix b/nixos/modules/security/ipa.nix
> @@ -0,0 +1,256 @@
> [...]
> +
> +      "opanldap/ldap.conf".source = ldapConf;
> +    }
> +      (mkIf cfg.chromiumSupport {
> +        "chromium/policies/managed/freeipa.json".text = ''
> +          { "AuthServerWhitelist": "*.${cfg.domain}" }
> +        '';
> +      })];

```suggestion
    (mkIf cfg.chromiumSupport {
      "chromium/policies/managed/freeipa.json".text = ''
        { "AuthServerWhitelist": "*.${cfg.domain}" }
      '';
    })];
```
