From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: avoid extra lines in pam files
Date: Fri, 12 Nov 2021 23:11:47 +0000
Message-ID: <145574.rc748634730@nixpkgs.nixlore.dev>
In-Reply-To: <145574.rc748517780@nixpkgs.nixlore.dev>
References: <145574@nixpkgs.nixlore.dev> <145574.rc748517780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145574#discussion_r748634730
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -370,156 +370,262 @@ let
> [...]
> -              "account sufficient ${pam_krb5}/lib/security/pam_krb5.so"}
> -          ${optionalString cfg.googleOsLoginAccountVerification ''
> +        (
> +          ''
> +            # Account management.
> +            account required pam_unix.so
> +          '' +
> +          optionalString use_ldap

yours is maybe a *little* bit more readable than the old one
