From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: testVersion: automatically detect package
Date: Fri, 09 Sep 2022 22:40:09 +0000
Message-ID: <190577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190577
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Currently the `package` name has to be set manually every time.

It would be great if `testVersion` can detect it somehow, so you don't have to repeat it (DRY).

Then a minimal config. looks like this:

```
 passthru.tests.version = testers.testVersion {}; 
```

There are some packages in nixpkgs that use some form where they don't have to write the package name, but my naive approach to just copy it to `testVersion`s code does not work.

https://github.com/NixOS/nixpkgs/blob/350fd0044447ae8712392c6b212a18bdf2433e71/pkgs/development/tools/amazon-qldb-shell/default.nix#L33

https://github.com/NixOS/nixpkgs/blob/d14d17e0f103ab03cd9fbe0f883569f19c36f6e7/pkgs/applications/misc/swaynotificationcenter/default.nix#L75-L78

As described in https://nixos.org/manual/nixpkgs/stable/#var-meta-tests.

https://github.com/NixOS/nixpkgs/blob/350fd0044447ae8712392c6b212a18bdf2433e71/pkgs/development/compilers/go-jsonnet/default.nix#L20-L23

cc @raboof @roberth  @0x4A6F @Artturin

Is there any chance this is possible with Nix?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/190577
