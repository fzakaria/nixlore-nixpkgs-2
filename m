From: "curbengh" <curbengh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot enable Google Authenticator TOTP for sshd
Date: Sun, 14 Mar 2021 07:07:13 +0000
Message-ID: <115044.c798849088@nixpkgs.nixlore.dev>
In-Reply-To: <115044@nixpkgs.nixlore.dev>
References: <115044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115044#issuecomment-798849088
X-GitHub-Login: curbengh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I replicated the ssh config on Ubuntu Server 20.04.2

```
# /etc/ssh/sshd_config
PasswordAuthentication no
Match user curben
  AuthenticationMethods publickey,keyboard-interactive
```

It resulted in similar behavior; it prompts for publickey + password + OTP. So, I think this behavior is expected.

I still feel googleAuthenticator should take precedence over ssh's passwordAuthentication.

```
  security.pam.services = {
    sshd.googleAuthenticator.enable = true;
  };


  services.openssh = {
    passwordAuthentication = false;
  }
```
