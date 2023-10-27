From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/pam: add pwquality
Date: Fri, 27 Oct 2023 17:25:19 +0000
Message-ID: <158513.rc1374862747@nixpkgs.nixlore.dev>
In-Reply-To: <158513.rc1374527316@nixpkgs.nixlore.dev>
References: <158513@nixpkgs.nixlore.dev> <158513.rc1374527316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158513#discussion_r1374862747
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -771,6 +771,7 @@ let
>  
>          password = autoOrderRules [
>            { name = "systemd_home"; enable = config.services.homed.enable; control = "sufficient"; modulePath = "${config.systemd.package}/lib/security/pam_systemd_home.so"; }
> +          { name = "pwquality"; enable = config.security.pam.pwquality.enable; control = "required"; modulePath = "${lib.getLib config.security.pam.pwquality.package}/lib/security/pam_pwquality.so"; }

It should be either `requisite` or `required`. I would suggest `requisite` to be safe, since that will prevent any later modules from running at all. I don't know whether it makes a difference in the `password` flow in practice.
