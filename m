From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/etc: simplify source path handling
Date: Sat, 25 Sep 2021 12:39:39 +0000
Message-ID: <139431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139431
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Copy of commit msg
This change is strictly functionally equivalent because we're just lifting the transformation of `source` out of `mapAttrs` to the single point of use (in escapeShellArgs).

This is also much faster because we can skip a map over all `etc` items.

#### Discussion
This is an improved implementation of https://github.com/NixOS/nixpkgs/pull/136474.
It's identical to @andir's fix in https://github.com/NixOS/nixpkgs/pull/136687.

Test this with
```
system() { nix eval github:$1#nixosTests.systemd.outPath; }
# Compare this PR's commit with its parent
diff -u <(system erikarvstedt/nixpkgs/etc-simplify-source) <(system nixos/nixpkgs/f05a99e116df08af551c7c49e7d4aa4020d43acd)
# => no difference
```
cc @nrdxp, @andir, @waldheinz, @Mic92

---
GitHub: https://github.com/NixOS/nixpkgs/pull/139431
base-commit: 5fe6a9058528badebc3980fca70e8c0b26d9a6b0
