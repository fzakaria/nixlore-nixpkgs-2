From: "sdier" <sdier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libressl: netcat doesn't work on macos
Date: Sat, 24 Oct 2020 21:40:23 +0000
Message-ID: <101601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101601
X-GitHub-Login: sdier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
netcat from libressl doesn't work on macos

**To Reproduce**
Steps to reproduce the behavior:
1. as root: dtruss -W nc
2. nc localhost 22
3. note that the socket open shown in dtruss shows error 41

**Expected behavior**
Connects.

**Additional context**
I have opened https://github.com/libressl-portable/portable/issues/631

I don't think anyone actually ever used this successfully on macos.  I suspect it should be disabled from building for this platform if possible until its fixed so nobody else has to go through the debugging.

**Notify maintainers**
@fpletz 
@thoughtpolice 

**Metadata**
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.6.0, macOS `
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(sdier): `"home-manager, nixpkgs-21.03pre246624.cfed29bfcb2"`
 - nixpkgs: `/Users/sdier/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: libressl.nc
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101601
