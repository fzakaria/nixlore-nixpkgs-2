From: "jbg" <jbg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnupg 2.3.x update broke smartcard (Yubikey) support on Darwin
Date: Fri, 19 Aug 2022 10:32:54 +0000
Message-ID: <155629.c1220518752@nixpkgs.nixlore.dev>
In-Reply-To: <155629@nixpkgs.nixlore.dev>
References: <155629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155629#issuecomment-1220518752
X-GitHub-Login: jbg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm facing this problem with gpg 2.3.7 on Darwin, and `disable-ccid` in scdaemon.conf doesn't fix it.

After downgrading to 2.3.6 it works again (only with `disable-ccid` though).

On 2.3.7, with `disable-ccid` the card does light up when I run `gpg --card-status`, but then I get:

```
gpg: selecting card failed: Operation not supported by device
gpg: OpenPGP card not available: Operation not supported by device
```

Without `disable-ccid`, the card doesn't even light up (and output is the same).
