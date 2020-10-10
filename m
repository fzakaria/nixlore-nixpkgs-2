From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: enable homed
Date: Sat, 10 Oct 2020 09:47:08 +0000
Message-ID: <98299.rc502771421@nixpkgs.nixlore.dev>
In-Reply-To: <98299.rc496440859@nixpkgs.nixlore.dev>
References: <98299@nixpkgs.nixlore.dev> <98299.rc496440859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98299#discussion_r502771421
X-GitHub-Login: kloenk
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

Can you give me an example of how to configure this? I'm not that good with pam
