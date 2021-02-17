From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] implement fscrypt for PAM
Date: Wed, 17 Feb 2021 16:45:18 +0000
Message-ID: <101604.rc577770619@nixpkgs.nixlore.dev>
In-Reply-To: <101604.patch.36a3b9d6b131@nixpkgs.nixlore.dev>
References: <101604@nixpkgs.nixlore.dev> <101604.patch.36a3b9d6b131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101604#discussion_r577770619
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -851,6 +868,7 @@ in
>        ++ optional config.services.sssd.enable pkgs.sssd
>        ++ optionals config.krb5.enable [pam_krb5 pam_ccreds]
>        ++ optionals config.security.pam.enableOTPW [ pkgs.otpw ]
> +      ++ optionals config.security.pam.enableFscrypt [pkgs.fscrypt-experimental]

```suggestion
      ++ optionals config.security.pam.enableFscrypt [ pkgs.fscrypt-experimental ]
```
