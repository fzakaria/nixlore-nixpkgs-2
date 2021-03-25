From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: Re-enable database encryption, fixes SQLCipher
Date: Thu, 25 Mar 2021 14:48:59 +0000
Message-ID: <117555.c806885864@nixpkgs.nixlore.dev>
In-Reply-To: <117555@nixpkgs.nixlore.dev>
References: <117555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117555#issuecomment-806885864
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I tried to decrypt the database and provide the database decrypted to Signal, but it didn't really like it and further bugs appeared.
> 
> Just to clarify (in case you've already tested this): So with a unencrypted / normal SQLite DB (as it is currently the case) this change breaks everything again ([signalapp/Signal-Desktop#4513](https://github.com/signalapp/Signal-Desktop/issues/4513) or other bugs)?

Correct. It will cause a SQLITE_NOTADB at startup, IMHO a good way to do this would be to wrap signal-desktop with a preStart script which would test if it's encrypted using `~/.config/Signal/config.json`-key, if so, it would let it alone, otherwise, it would take a "backup" and attempt a re-encryption using `ATTACH` SQLCipher features and then continue startup.

This way, it would make a seamless transition with minimal data loss for everyone.

> Anyway, thanks for this PR! I'll have a closer look later.

You're welcome :)
