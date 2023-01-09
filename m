From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freeipa: init at 4.10.1
Date: Mon, 09 Jan 2023 07:47:33 +0000
Message-ID: <207115.rc1064351910@nixpkgs.nixlore.dev>
In-Reply-To: <207115.patch.6d299334b0ca@nixpkgs.nixlore.dev>
References: <207115@nixpkgs.nixlore.dev> <207115.patch.6d299334b0ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207115#discussion_r1064351910
X-GitHub-Login: bjornfor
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

Would it be a good idea to update the file atomically (`cp src tmp && mv tmp final`)?
