From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dovecot: make ssl_dh optional
Date: Wed, 05 Jan 2022 18:52:03 +0000
Message-ID: <152367.c1005990732@nixpkgs.nixlore.dev>
In-Reply-To: <152367@nixpkgs.nixlore.dev>
References: <152367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152367#issuecomment-1005990732
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I understand correctly:
* dh parameters increase security for prime field- but not elliptic curve based algorithms
* default dovecot configuration still allows prime field-based algorithms
* by default dovecot will generate dh parameters anyway, but smaller ones: according to your link
> When Dovecot starts up for the first time, it generates new 512bit and 1024bit Diffie Hellman parameters and saves them into <prefix>/var/lib/dovecot/ssl-parameters.dat.

(on my systemd nixos provided ones are 2048 bits)

So I'm not sure this change is warranted. But granted it probably does not make much of a difference as modern clients probably use elliptic curves.
