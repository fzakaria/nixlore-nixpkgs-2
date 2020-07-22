From: "philandstuff" <philandstuff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh: hash ssh_known_hosts file
Date: Wed, 22 Jul 2020 09:34:08 +0000
Message-ID: <93542.c662350752@nixpkgs.nixlore.dev>
In-Reply-To: <93542@nixpkgs.nixlore.dev>
References: <93542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93542#issuecomment-662350752
X-GitHub-Login: philandstuff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+0 from me - I'm neither in favour nor against this change.  It seems like an incredibly small benefit, but also an incredibly small cost.

There is code out there to brute force hashed known hosts - John the Ripper (a password cracking tool) has a mode for cracking hashed known_hosts, and known hosts are in some ways an easier problem than passwords as they are not designed to be high entropy.  Particularly private IPs (RFC 1918) can be enumarated, so hashing these provides little protection.  Hostnames require a bit more thought, but you can easily feed a dictionary into it, and people are not going to be designing hostnames to be hard to guess.

However I agree there is not a lot of cost to hashing the known hosts file, I can't really think of a useful use of keeping it plaintext in the specific case that it was generated as part of a nixos configuration (whereas I *can* think of uses for manually-managed known_hosts files, which doesn't apply here).  Hence, to repeat myself, I'm +0 on this.
