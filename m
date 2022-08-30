From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sshd: revisit default enabled KexAlgorithms, MACs, Ciphers, and hostkeyalgorithms
Date: Tue, 30 Aug 2022 17:11:35 +0000
Message-ID: <113729.c1231941233@nixpkgs.nixlore.dev>
In-Reply-To: <113729@nixpkgs.nixlore.dev>
References: <113729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113729#issuecomment-1231941233
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using this [tool](https://www.sshaudit.com/) NixOS gets 81/100 by default: pretty good.
The only "problems" are that:

1.  OpenSSH enables the `sntrup761x25519-sha512@openssh.com` cipher (the post-quantum NTRU Prime thing), which is a pretty [controversial](http://blog.cr.yp.to/20220805-nsa.html) choice and it's not well understood.

2. `diffie-hellman-group-exchange-sha256 (2048-bit)` which should be replaced with something with >3072 bits.

3. a bunch of encrypt-then-MAC instead of MAC-then-encrypt MACs which are theoretically weaker.

IMHO 1. should be really disabled, the other points are pretty weak and not worth the loss of client/server compatibility.
