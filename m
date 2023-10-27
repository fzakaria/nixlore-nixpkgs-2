From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/pam: add pwquality
Date: Fri, 27 Oct 2023 12:46:22 +0000
Message-ID: <158513.rc1374527316@nixpkgs.nixlore.dev>
In-Reply-To: <158513.patch.d1a069c8d3bd@nixpkgs.nixlore.dev>
References: <158513@nixpkgs.nixlore.dev> <158513.patch.d1a069c8d3bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158513#discussion_r1374527316
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -771,6 +771,7 @@ let
>  
>          password = autoOrderRules [
>            { name = "systemd_home"; enable = config.services.homed.enable; control = "sufficient"; modulePath = "${config.systemd.package}/lib/security/pam_systemd_home.so"; }
> +          { name = "pwquality"; enable = config.security.pam.pwquality.enable; control = "required"; modulePath = "${lib.getLib config.security.pam.pwquality.package}/lib/security/pam_pwquality.so"; }

i'm not sure if this should be `requisite` `sufficient` or `required` tbh.
the docs (https://github.com/libpwquality/libpwquality/blob/master/doc/man/pam_pwquality.8.pod#examples) show `required` for this and `pam_unix` but this blogpost (https://deer-run.com/users/hal/linux_passwords_pam.html)  uses `requisite` for this and `sufficient` like we do for `pam_unix`
