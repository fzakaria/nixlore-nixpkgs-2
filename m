From: "MalteT" <MalteT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make implications of `security.pam.yubico.enable` more obvious
Date: Mon, 28 Mar 2022 17:32:31 +0000
Message-ID: <166076.c1080946993@nixpkgs.nixlore.dev>
In-Reply-To: <166076@nixpkgs.nixlore.dev>
References: <166076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166076#issuecomment-1080946993
X-GitHub-Login: MalteT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes! I've actually managed to fix the hole with some help from the NixOS matrix server:

The complete config for reference:
```nix
 security.pam = {
    yubico = {
      enable = false;
      mode = "challenge-response";
      control = "sufficient";
    };
    services.login.yubicoAuth = true;
    services.swaylock.yubicoAuth = true;
  };
```
Replacing the problematic option with `security.pam.services.<name>.yubicoAuth = true` fixed the issue. I've tested logging in (both local and remotely) aswell as swaylock and everything seems to behave (no login via ssh without password entry/key usage).

I'll assemble a PR. Thanks for your quick response!
