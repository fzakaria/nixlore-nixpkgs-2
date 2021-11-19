From: "rkjnsn" <rkjnsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] xfce4-screensaver: init at 4.16.0
Date: Fri, 19 Nov 2021 20:56:46 +0000
Message-ID: <146665.rc753527136@nixpkgs.nixlore.dev>
In-Reply-To: <146665@nixpkgs.nixlore.dev>
References: <146665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146665#discussion_r753527136
X-GitHub-Login: rkjnsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/xfce.nix b/nixos/modules/services/x11/desktop-managers/xfce.nix
> @@ -168,5 +169,6 @@ in
>        xfce4-notifyd
>      ];
>  
> +    security.pam.services.xfce4-screensaver.unixAuth = true;

This is how `mate.nix` handles specifying PAM rules for its screen locker. It's a bit unfortunate that the screen locker will be broken (the user will be unable to unlock the screen once locked) if a user tries to use xfce4-screensaver without Xfce being enabled at the system level (or PAM rules for it being specified for it through other means).

The package for xsecurelock appears to work around the issue by explicitly (and unconditionally) setting `--with-pam-service-name=login` so the locker will use `/etc/pam.d/login` instead of needing it's own configuration, but this seems quite suboptimal as it makes it impossible to have a custom config for it. (E.g., I could imagine wanting to require a password for initial login (or even needing to, e.g., to unlock an encrypted home directory), but wanting to be able to unlock the screen with just a fingerprint.

It would be nice if NixOS could somehow provide system-wide defaults for different types of applications (local access, remote access, screen lock, et cetera) that work out of the box for all relevant programs, while still allowing the settings for individual programs to be overridden if desired, but that is obviously well out of the scope for this pull request.
