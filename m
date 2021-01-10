From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Deprecate use of stdenv.lib across Nixpkgs
Date: Sun, 10 Jan 2021 11:47:32 +0000
Message-ID: <108938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108938
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Carry over discussion from IRC #nixos-dev and #108934. Inspired by the doc change in c06b2b3d671da4847f950e7e9041920b40eca0bf recommending top-level usage of `lib` over `stdenv.lib`, we want to reduce confusion for newcomers and unnecessary complexity by making `lib` the canonical way to access the Nix library. We may still want to keep `stdenv.lib` to not break external code, and place a `trace` or similar at its definition site.

```ShellSession
$ nix-shell -p ag --run 'ag "stdenv\.lib" -l | wc -l'
11783
```

There are over 11000 files where `stdenv.lib` occurs at least once. Beyond splitting this change across multiple PRs, in what ways can the change be automated?

Pinging @alyssais @Profpatsch @FRidh @Atemu @ehmry

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108938
