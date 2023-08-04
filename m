From: "gytis-ivaskevicius" <gytis-ivaskevicius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add lib.getExe' function
Date: Fri, 04 Aug 2023 13:25:59 +0000
Message-ID: <247115.c1665606012@nixpkgs.nixlore.dev>
In-Reply-To: <247115@nixpkgs.nixlore.dev>
References: <247115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247115#issuecomment-1665606012
X-GitHub-Login: gytis-ivaskevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After not sure how many years I may only now find out about this feature:
```
nix-repl> toString oxygen
"/nix/store/hwiqax93mgl5fv0w0jycb87h2xvgz2f5-oxygen-5.27.6-bin"

nix-repl> :b oxygen

This derivation produced the following outputs:
  bin -> /nix/store/hwiqax93mgl5fv0w0jycb87h2xvgz2f5-oxygen-5.27.6-bin
  dev -> /nix/store/cl4dha602ljs6vry2ccw73mpr1kxmncx-oxygen-5.27.6-dev
  out -> /nix/store/54g6b8b44388kxqzm3w3qh345q9v2hzp-oxygen-5.27.6

nix-repl> toString acl
"/nix/store/7djfrlhxlfmdk2cdafhg6gx2ykqwf99n-acl-2.3.1-bin"

nix-repl> :b acl

This derivation produced the following outputs:
  bin -> /nix/store/7djfrlhxlfmdk2cdafhg6gx2ykqwf99n-acl-2.3.1-bin
  dev -> /nix/store/d2b85ipf9jz0mdphzkzipls7cgnsfj59-acl-2.3.1-dev
  doc -> /nix/store/lq027yz89vc2c28c3678kvm4d6d4mq8i-acl-2.3.1-doc
  man -> /nix/store/dq5hv904jlkc4dwfcjmpg0c88r644qf3-acl-2.3.1-man
  out -> /nix/store/k64mgy0pwn8vh0zdfafplbxpllavd1jm-acl-2.3.1
```
Whenever stringifying derivation it results in `bin` output if it is available. Where is this implemented? I assume its `nix` feature, is it documented anywhere?

I would like some confirmation on this but I don't think that I have much of a use for the current implementation of `lib.getExe` if that's the case. It makes me wonder what is the usecase for `lib.getBin` since one may just stringify the derivation
