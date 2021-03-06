From: "Patagonicus" <Patagonicus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot enable Google Authenticator TOTP for sshd
Date: Sat, 06 Mar 2021 10:32:38 +0000
Message-ID: <115044.c791909238@nixpkgs.nixlore.dev>
In-Reply-To: <115044@nixpkgs.nixlore.dev>
References: <115044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115044#issuecomment-791909238
X-GitHub-Login: Patagonicus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can tell your problem is caused by [this line in sshd.nix](https://github.com/NixOS/nixpkgs/blob/ba1fa0c60406a21b933f5cb1625e80ac0da84f50/nixos/modules/services/networking/ssh/sshd.nix#L473). Specifically it disables unixAuth if password authentication is disabled. You can override it with:

```
security.pam.services.sshd.unixAuth = lib.mkForce true;
```

(You'll need to add `lib` to `{ config, pkgs, ... }:` at the beginning of your configuration.nix if it's not in there yet)

With that I get password authentication + TOTP. I'm not sure why it's still asking me for a password, it seems to be doing pubkey + password + TOTP, but this is also the first time I've used google-authenticator with PAM.
