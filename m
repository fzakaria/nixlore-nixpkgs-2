From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] modules-closure.sh: rewrite to use modinfo + small rust program
Date: Sat, 30 Jan 2021 20:00:15 +0000
Message-ID: <109094.c770272414@nixpkgs.nixlore.dev>
In-Reply-To: <109094@nixpkgs.nixlore.dev>
References: <109094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109094#issuecomment-770272414
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-build copy-modules-closure
...

hash mismatch in fixed-output derivation '/nix/store/0vg9677q2zybiwhmhp7n6aazvy1ay2lp-copy-modules-closure-0.1.0-vendor.tar.gz':
  wanted: sha256:09kfhrsi98d0353zq4xqh9ckvfzg3k7bpn6a1rpyj74qakw2z3m1
  got:    sha256:090ay39k7mapcm78a7dijaprry2h79rpl25pmf79sgi8j7ih748h

```

With the hash fixed, cross-compiling also works (untested binary). So what you had to do is likely fine. Weird about the hash, I guess one of your earlier hacking session didn't end up with a proper hash change?
