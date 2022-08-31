From: "virusdave" <virusdave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix installer updates shell profiles for the wrong user
Date: Wed, 31 Aug 2022 18:37:58 +0000
Message-ID: <189043.c1233284080@nixpkgs.nixlore.dev>
In-Reply-To: <189043@nixpkgs.nixlore.dev>
References: <189043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189043#issuecomment-1233284080
X-GitHub-Login: virusdave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting - so the issue at high level is that something is executing a core nix function having setuid to `root` but left the `$HOME` environment variable in place.  This isn't inherently _wrong_, but prior to the change associated with the (original) warning message, it could have some surprising consequences.

I'd be happy to look over `install-nix.sh` to see what exactly it's doing that would cause this, and make sure it's innocuous (or fix it if not), but i don't see it in this repo and i'm not sure where it is located.
