From: "ranfdev" <ranfdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: help packaging cisco packet-tracer computer networking tool:
Date: Wed, 20 Jan 2021 17:57:54 +0000
Message-ID: <97635.c763826589@nixpkgs.nixlore.dev>
In-Reply-To: <97635@nixpkgs.nixlore.dev>
References: <97635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97635#issuecomment-763826589
X-GitHub-Login: ranfdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've edited @buckley310 derivation a bit to suit my needs.
I run packettracer with bubblewrap, so it can't access the net and I can skip the login

https://gist.github.com/ranfdev/88c4b49a26b1c9ed5fb540f0cbf75532

To run (you probably need to add the nixpkgs-unstable channel before):
```bash
nix-shell -p "with import <nixpkgs-unstable> {}; callPackage ./packet-tracer.nix {}" --run packettracer
```
