From: "chandradeepdey" <chandradeepdey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: enable homed
Date: Tue, 29 Sep 2020 06:14:50 +0000
Message-ID: <98299.rc496440859@nixpkgs.nixlore.dev>
In-Reply-To: <98299@nixpkgs.nixlore.dev>
References: <98299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98299#discussion_r496440859
X-GitHub-Login: chandradeepdey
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

This makes `pam_acct_mgmt()` equivalent to `int pam_acct_mgmt() {    return PAM_SUCCESS; }` in most situations.
We have the same problem in Arch. I would suggest either patching systemd or following https://github.com/systemd/systemd/issues/16906#issuecomment-692088553 for minimum (one) loopholes.

Edit: oh i just noticed the pam_unix.so on top of pam_systemd_home.so.  In that case `pam_acct_mgmt()`will fail with `PAM_AUTHTOK_UNAVAIL` for homed managed users. pam_unix.so modules should be conditionally skipped based on the return value of pam_systemd_home.so. The only exception to this is the session module.
