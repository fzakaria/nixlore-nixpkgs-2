From: "nasyxx" <nasyxx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to change/override the default clang compiler of stdenv globally?
Date: Sun, 25 Oct 2020 16:28:36 +0000
Message-ID: <101662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101662
X-GitHub-Login: nasyxx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I would like to change the default clang compiler to clang_10 on macOS.  

I used this overlay first, but an infinite recursion appeared.

```nix
self: super:

{
  stdenv = super.overrideCC super.stdenv super.clang_10;
}
```

Currently, I use this overlay:

```nix
self: super:

{
  clangStdenv = super.overrideCC super.clangStdenv super.clang_10;
}
```

However, it not worked as except.

Can someone help me to override the default compiler of stdenv globally?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101662
