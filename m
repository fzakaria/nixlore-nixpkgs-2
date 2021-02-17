From: "toraritte" <toraritte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mkDerivation error message not helpful when `version` isn't present ("error: derivation name missing")
Date: Wed, 17 Feb 2021 22:03:29 +0000
Message-ID: <113520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113520
X-GitHub-Login: toraritte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Removed the `version` attribute from `mkDerivation` when hacking on a package, mistook `pname` for `name`, then tried to build it thinking all's fine when I received the `error: derivation name missing`.

**Steps to reproduce the behavior:**
```nix
# nixpkgs/pkgs/servers/sip/freeswitch/default.nix
stdenv.mkDerivation rec {
  pname = "freeswitch";
  # version = "0.1";
  src = fetchFromGitHub {
  # ...
```
```text
~/clones/nixpkgs $ nix-shell . -A freeswitch
error: derivation name missing
```

**Expected behavior**
An error message that points out that `mkDerivation`'s input attribute set has to have either a `name` attribute, or a `pname` **and** a `version` attribute (as per [RFC-0035](https://github.com/NixOS/rfcs/pull/35)). The [Nixpkgs manual entry](https://nixos.org/manual/nixpkgs/stable/#sec-using-stdenv) is clear about this, but I though only `name` is present, and I missed the `p` so it took a while to track it down...

**Additional context**
The error message is coming [from `derivation`](https://github.com/NixOS/nix/blob/1b578255245e2e1347059ad7d9171cf822c723a8/src/libexpr/get-drvs.cc#L49-L57) but I understand that this should be handled probably in [pkgs/stdenv/generic/make-derivation.nix](../tree/master/pkgs/stdenv/generic/make-derivation.nix).

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.89, NixOS, 20.09.2624.1eff582e7ea (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.09.2624.1eff582e7ea"`
 - channels(toraritte): `"nixos-20.09.3009.8e78c2cfbae"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: `mkDerivation` (?)
# a list of nixos modules affected by the problem
module: `stdenv`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/113520
