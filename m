From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: enable homed
Date: Mon, 28 Sep 2020 09:33:15 +0000
Message-ID: <98299.rc495809323@nixpkgs.nixlore.dev>
In-Reply-To: <98299.rc495803079@nixpkgs.nixlore.dev>
References: <98299@nixpkgs.nixlore.dev> <98299.rc495803079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98299#discussion_r495809323
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -419,6 +431,8 @@ let
>  
>            # Password management.
>            password sufficient pam_unix.so nullok sha512
> +          ${optionalString cfg.enableHomed
> +          "-password [success=1 default=ignore] ${pkgs.systemd}/lib/security/pam_systemd_home.so"}

I took this from an arch vm. Not exactly sure how it works, but it seems to work under arch
