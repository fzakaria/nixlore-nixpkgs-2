From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Disable jit support for rubyMinimal - to reduce closure size significantly
Date: Wed, 03 Jun 2020 21:16:43 +0000
Message-ID: <89445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89445
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I'm hunting down packages that reference gcc. One of them is `ruby` (maintainers: @vrthra & @manveru ). Here's why:

```
$ nix why-depends nixpkgs.ruby nixpkgs.gcc
/nix/store/8nlbhrrs2y2y3y7alqj8h40q8hh9miyf-ruby-2.6.6
╚═══lib/ruby/2.6.0/x86_64-linux/rbconfig.rb: …CONFIG["MJIT_CC"] = "/nix/store/2ddwl0cyff2cd4dkb2nqf1xich7halj0-gcc-wrapper-9.3.0/bin/gcc".  CO…
    => /nix/store/2ddwl0cyff2cd4dkb2nqf1xich7halj0-gcc-wrapper-9.3.0
```

The fault is ~~JIT support, which is enabled by default~~ the fact that the build flag `removeReferencesToCC` doesn't remove all references, as one might expect (EDIT, see: https://github.com/NixOS/nixpkgs/pull/89726#issuecomment-640226713 ).

I'm up to including this feature, but I was wondering perhaps it'd be legit to disable this feature for the `rubyMinimal` derivation? I opened a PR at https://github.com/NixOS/nixpkgs/pull/89726#issuecomment-640226713 (EDIT).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89445
