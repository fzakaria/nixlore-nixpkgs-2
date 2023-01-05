From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freeipa: init at 4.10.1
Date: Thu, 05 Jan 2023 14:58:44 +0000
Message-ID: <207115.rc1062568232@nixpkgs.nixlore.dev>
In-Reply-To: <207115.patch.6d299334b0ca@nixpkgs.nixlore.dev>
References: <207115@nixpkgs.nixlore.dev> <207115.patch.6d299334b0ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207115#discussion_r1062568232
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/ipa.nix b/nixos/modules/security/ipa.nix
> @@ -0,0 +1,249 @@
> [...]
> +    URI ldaps://${cfg.server}
> +    BASE ${cfg.basedn}
> +    TLS_CACERT /etc/ipa/ca.crt
> +  '';
> +  nssDb = pkgs.runCommand "ipa-nssdb" {
> +    nativeBuildInputs = [ pkgs.nss.tools ];
> +  } ''
> +    set -x

```suggestion
    nativeBuildInputs = [ pkgs.nss.tools ];
  } ''
```
