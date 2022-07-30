From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests/k3s: add multi-node test, test basic flannel networking
Date: Sat, 30 Jul 2022 18:59:20 +0000
Message-ID: <182445.c1200277429@nixpkgs.nixlore.dev>
In-Reply-To: <182445@nixpkgs.nixlore.dev>
References: <182445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182445#issuecomment-1200277429
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for catching that @superherointj!

It looks like I had an extra layer of function calls because I didn't have an `import` in `tests/k3s/default.nix`; actually `import`ing there makes the attributes be actual test derivations rather than functions that `nix build` doesn't evaluate.

I've verified with what I've got now both:

```
$ nix-build -A k3s.passthru.tests.single-node
$ nix build '.#k3s.passthru.tests.multi-node'
```

work as I'd expect.

Want to double check this works like you'd expect now?

For what it's worth, I modeled `tests/k3s/default.nix` off the `kubernetes` tests setup, and I clearly messed something up in trying to simplify down from the k8s ones since theirs worked fine. Just some bad refactoring on my part I think.
