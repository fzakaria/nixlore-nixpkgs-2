From: "curbengh" <curbengh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot enable Google Authenticator TOTP for sshd
Date: Mon, 08 Mar 2021 08:43:15 +0000
Message-ID: <115044.c792583160@nixpkgs.nixlore.dev>
In-Reply-To: <115044@nixpkgs.nixlore.dev>
References: <115044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115044#issuecomment-792583160
X-GitHub-Login: curbengh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure why it's still asking me for a password

My guess is unixAuth = password prompt. Enabling googleAuthenticator also enables unixAuth ([pam.nix](https://github.com/NixOS/nixpkgs/blob/8b10d91d0c687ad0e3f781b8d3c2ab6a3ef8ba61/nixos/modules/security/pam.nix#L424:L427)).

---

https://github.com/NixOS/nixpkgs/blob/ba1fa0c60406a21b933f5cb1625e80ac0da84f50/nixos/modules/services/networking/ssh/sshd.nix#L473

A workaround can be,
``` diff
-        unixAuth = cfg.passwordAuthentication;
+        unixAuth = cfg.passwordAuthentication || config.security.pam.services.sshd.googleAuthenticator.enable;
```
This may cause confusion because user expects no password prompt when ssh's passwordAuthentication is disabled, but password prompt is still there due to PAM/unixAuth.

We can clarify by adding a note to [security.pam.services.<name>.googleAuthenticator.enable](https://search.nixos.org/options?channel=20.09&from=0&size=50&sort=relevance&query=googleAuthenticator) that enabling it on sshd doesn't disable password prompt if user's password is set.

---

This also affects other pam services like `duoSecurity` and `gnupg`.

Another approach is to separate those pam services from unixAuth.

https://github.com/NixOS/nixpkgs/blob/8b10d91d0c687ad0e3f781b8d3c2ab6a3ef8ba61/nixos/modules/security/pam.nix#L419-L426

---

https://github.com/NixOS/nixpkgs/blob/8b10d91d0c687ad0e3f781b8d3c2ab6a3ef8ba61/nixos/modules/security/pam.nix#L415-L416

Looks like the dependency cannot be removed.
