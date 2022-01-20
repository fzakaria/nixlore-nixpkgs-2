From: "KyleOndy" <KyleOndy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnupg 2.3.x update broke smartcard (Yubikey) support on Darwin
Date: Thu, 20 Jan 2022 19:07:48 +0000
Message-ID: <155629.c1017832958@nixpkgs.nixlore.dev>
In-Reply-To: <155629@nixpkgs.nixlore.dev>
References: <155629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155629#issuecomment-1017832958
X-GitHub-Login: KyleOndy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Adding `disable-ccid` to `~/.gnupg/scdaemon.conf` fixes smart card support.
> 
> https://dev.gnupg.org/T5415#145864

Had to do this too. For anyone else finding this:

```nix
programs.gpg.scdaemonSettings = { disable-ccid = truel };
```
