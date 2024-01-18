From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (ssh) authentication fails for root with empty password on netboot image
Date: Thu, 18 Jan 2024 22:03:25 +0000
Message-ID: <119710.c1899293945@nixpkgs.nixlore.dev>
In-Reply-To: <119710@nixpkgs.nixlore.dev>
References: <119710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119710#issuecomment-1899293945
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@deliciouslytyped Thanks for investigating this.

I lost half an hour trying to set up a NixOS VM test machine that allows SSH with empty password.

## How to configure a NixOS machine to allow SSH for root with empty password

```nix
users.users.root.hashedPassword = ""; # "" means passwordless login
services.openssh.settings.PermitRootLogin = "yes";
services.openssh.settings.PermitEmptyPasswords = "yes";
security.pam.services.sshd.allowNullPassword = true;
```
