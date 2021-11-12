From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: avoid extra lines in pam files
Date: Fri, 12 Nov 2021 23:08:22 +0000
Message-ID: <145574.rc748633656@nixpkgs.nixlore.dev>
In-Reply-To: <145574.rc748517780@nixpkgs.nixlore.dev>
References: <145574@nixpkgs.nixlore.dev> <145574.rc748517780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145574#discussion_r748633656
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

nope doesn't look better :/
```
      text = mkDefault ( ''
        # Account management.
        account required pam_unix.so
        '' + optionalString use_ldap ''
          account sufficient ${pam_ldap}/lib/security/pam_ldap.so
        '' + optionalString (config.services.sssd.enable && cfg.sssdStrictAccess==false) ''
          account sufficient ${pkgs.sssd}/lib/security/pam_sss.so
        '' + optionalString (config.services.sssd.enable && cfg.sssdStrictAccess) ''
          account [default=bad success=ok user_unknown=ignore] ${pkgs.sssd}/lib/security/pam_sss.so
        '' + optionalString config.krb5.enable ''
          account sufficient ${pam_krb5}/lib/security/pam_krb5.so
        '' + optionalString cfg.googleOsLoginAccountVerification ''
          account [success=ok ignore=ignore default=die] ${pkgs.google-compute-engine-oslogin}/lib/pam_oslogin_login.so
          account [success=ok default=ignore] ${pkgs.google-compute-engine-oslogin}/lib/pam_oslogin_admin.so
        '' + ''
```

![image](https://user-images.githubusercontent.com/56650223/141593699-007ff9bf-cb94-4acb-b1fb-291e8b11aa68.png)

i think it just isn't possible to do these well
