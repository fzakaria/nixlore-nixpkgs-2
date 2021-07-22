From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PAM service configuration blocks `login` for AD users
Date: Thu, 22 Jul 2021 11:11:28 +0000
Message-ID: <128116.c884831946@nixpkgs.nixlore.dev>
In-Reply-To: <128116@nixpkgs.nixlore.dev>
References: <128116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128116#issuecomment-884831946
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: This seems to be related to the section following [this line](https://github.com/NixOS/nixpkgs/blob/d1aa855491b03eeb91a474deb43df89a7c03f484/nixos/modules/security/pam.nix#L420) in the pam module.

Namely, if any of `config.security.pam.enableEcryptfs`, `cfg.pamMount`, `cfg.enableKwallet`, `cfg.enableGnomeKeyring`, `cfg.googleAuthenticator.enable`, `cfg.gnupg.enable` or `cfg.duoSecurity.enable` is true, `pam_unix.so` is `required`, breaking any remote auth (like LDAP/AD/...). Why is this the case? Do these things (like kwallet or gnome-keyring) only work when called after `pam_unix.so`?
