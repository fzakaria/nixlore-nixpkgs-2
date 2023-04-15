From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codon: 0.15.5 -> 0.16.1
Date: Sat, 15 Apr 2023 15:58:21 +0000
Message-ID: <226125.c1509878547@nixpkgs.nixlore.dev>
In-Reply-To: <226125@nixpkgs.nixlore.dev>
References: <226125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226125#issuecomment-1509878547
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle Thanks! Turns out the dependencies are different on Darwin systems.

I tried it in a virtual machine, and now I'm getting

```
./result/bin/codon --version
dyld: Library not loaded: /nix/store/vq59agppci8ll3n7bfgyzkdx08gyhp0m-codon-0.16.0/lib/libcodonc.dylib
  Referenced from: /Users/paveloom/Playground/nixpkgs/./result/bin/codon
  Reason: image not found
Abort trap: 6
```

Seems like the binary looks into a wrong directory.
