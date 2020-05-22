From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wireguard-go: binary has wrong name, breaks wireguard-tools
Date: Fri, 22 May 2020 01:38:54 +0000
Message-ID: <88567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88567
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The `wireguard-go` package is supposed to vend a binary called `wireguard-go`. Instead it's vending a binary called `wireguard`. The upstream repo has a Makefile that explicitly passes `-o wireguard-go` to `go build`. I don't see any equivalent in our `wireguard-go` package (which bypasses the Makefile).

This is a problem both because of breaking expectations, and also because the `wireguard-tools` package makes the assumption that `wireguard-go` provides a binary called `wireguard-go`. In particular, the `wg-quick` script tries to invoke the binary `wireguard-go` as part of the `wg-quick up` subcommand.

**To Reproduce**
Steps to reproduce the behavior:
1. Build `wireguard-go`
2. See what binaries it provides

**Expected behavior**
It should provide `wireguard-go`.

**Notify maintainers**
@elseym @kirelagin @yegortimoshenko @zx2c4

Also the `wireguard-tools` maintainers, in case the resolution is to change `wireguard-tools` to use the name `wireguard` instead of `wireguard-go`: @elseym @ericsagnes @mic92 @zx2c4 @globin @ma27 @xwvvvvwx

**Metadata**
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.4.0, macOS 10.15.4`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.4`
 - channels(lilyball): `"nixpkgs-20.09pre226388.a0d7927a8c7"`
 - nixpkgs: `/Users/lilyball/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: [wireguard-go, wireguard-tools]
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/88567
