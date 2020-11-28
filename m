From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/pam: use structured settings for PAM configuration
Date: Sat, 28 Nov 2020 21:17:43 +0000
Message-ID: <105098.rc532107726@nixpkgs.nixlore.dev>
In-Reply-To: <105098.patch.4ad359662c4e@nixpkgs.nixlore.dev>
References: <105098@nixpkgs.nixlore.dev> <105098.patch.4ad359662c4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105098#discussion_r532107726
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -369,233 +409,272 @@ let
> [...]
> +        }]);
> +
> +        auth = (optional cfg.googleOsLoginAuthentication {
> +          control = {success = "done";  perm_denied = "bad";  default = "ignore"; };
> +          path = "${pkgs.google-compute-engine-oslogin}/lib/pam_oslogin_login.so";
> +        }) ++
> +        (optional cfg.rootOK {control = "sufficient"; path = "pam_rootok.so";}) ++
> +        (optional cfg.requireWheel { control = "required"; path = "pam_wheel.so use_uid"; }) ++

Shouldn't `use_uid` be passed as an argument?
