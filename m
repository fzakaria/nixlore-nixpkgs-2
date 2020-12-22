From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: enable homed
Date: Tue, 22 Dec 2020 14:23:46 +0000
Message-ID: <98299.rc547305378@nixpkgs.nixlore.dev>
In-Reply-To: <98299.rc496440859@nixpkgs.nixlore.dev>
References: <98299@nixpkgs.nixlore.dev> <98299.rc496440859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98299#discussion_r547305378
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -337,6 +345,8 @@ let
>          (''
>            # Account management.
>            account required pam_unix.so
> +          ${optionalString cfg.enableHomed
> +            "-account [success=1 default=ignore] ${pkgs.systemd}/lib/security/pam_systemd_home.so"}

Apparently, this should have been fixed in https://github.com/systemd/systemd/pull/17376, which should have landed in systemd 247.
