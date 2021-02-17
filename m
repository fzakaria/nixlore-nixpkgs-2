From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] implement fscrypt for PAM
Date: Wed, 17 Feb 2021 16:39:32 +0000
Message-ID: <101604.rc577766137@nixpkgs.nixlore.dev>
In-Reply-To: <101604.patch.36a3b9d6b131@nixpkgs.nixlore.dev>
References: <101604@nixpkgs.nixlore.dev> <101604.patch.36a3b9d6b131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101604#discussion_r577766137
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -429,6 +438,8 @@ let
>                  "auth optional ${pkgs.ecryptfs}/lib/security/pam_ecryptfs.so unwrap"}
>                ${optionalString cfg.pamMount
>                  "auth optional ${pkgs.pam_mount}/lib/security/pam_mount.so"}
> +              ${optionalString cfg.enableFscrypt
> +                "auth optional ${pkgs.fscrypt-experimental}/lib/security/pam_fscrypt.so"}

```suggestion
              ${optionalString cfg.enableFscrypt
                "auth optional ${pkgs.fscrypt-experimental}/lib/security/pam_fscrypt.so"}
              ${optionalString cfg.pamMount
                "auth optional ${pkgs.pam_mount}/lib/security/pam_mount.so"}
```

Nitpick but let's keep the order consistent with above.
