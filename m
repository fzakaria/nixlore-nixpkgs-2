From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freeipa: init at 4.10.1
Date: Sun, 15 Jan 2023 18:26:19 +0000
Message-ID: <207115.rc1070660997@nixpkgs.nixlore.dev>
In-Reply-To: <207115.rc1064351910@nixpkgs.nixlore.dev>
References: <207115@nixpkgs.nixlore.dev> <207115.rc1064351910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207115#discussion_r1070660997
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/ipa.nix b/nixos/modules/security/ipa.nix
> @@ -0,0 +1,250 @@
> [...]
> +        '';
> +      })];
> +
> +    system.activationScripts.ipa = stringAfter [ "etc" ] ''
> +            # libcurl requires a hard copy of the certificate
> +            if ! ${pkgs.diffutils}/bin/diff ${cfg.certificate} /etc/ipa/ca.crt > /dev/null 2>&1; then
> +              rm -f /etc/ipa/ca.crt
> +              cp ${cfg.certificate} /etc/ipa/ca.crt

This should not matter. The intendation is like this because of EOF.
