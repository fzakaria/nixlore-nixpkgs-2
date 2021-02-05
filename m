From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boot.initrd.luks: add reusePassphrases support for YubiKey 2FA
Date: Fri, 05 Feb 2021 13:35:19 +0000
Message-ID: <107402.c774036473@nixpkgs.nixlore.dev>
In-Reply-To: <107402@nixpkgs.nixlore.dev>
References: <107402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107402#issuecomment-774036473
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien

> I don't request you to change this code, rather I don't understand how it works today at all in the places from which you copy pasted it. How can the user type the passphrase in less than a second ? There must be something I haven't understood.

That timeout is an "interaction timeout", the code there breaks the `read` each second to check if `cryptsetup-askpass` didn't supply the passphrase already.

To see the point of it run

$ read -t 5 -r nya

type something but do not press "Enter", wait. You will get nothing in "$nya", and whatever you typed will be echoed in the command prompt now.

@ctem

Wouldn't it be better to use "/crypt-ramfs/passphrase" instead of "/crypt-ramfs/k_user" so that `cryptsetup-askpass` could set it too?
I mean, maybe YubiKey unlocking over ssh is not your use case, but surely it is possible, no?
