From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Make the bootsrap respect the contentAddressedByDefault setting
Date: Wed, 28 Apr 2021 08:33:52 +0000
Message-ID: <120993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120993
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Patch every `derivation` call in the bootsrap process to add it a
conditional `__contentAddressed` parameter.

That way, passing `contentAddressedByDefault` means that the entire
build closure of a system can be content addressed.

As an example,
```console
$ nix-build --experimental-features ca-derivations '<nixpkgs>' -A hello --arg config '{ contentAddressedByDefault = true; }'
```
Will build a `hello` package whose entire closure (both build closure and runtime dependencies) only consists of content-addressed paths (be they plain store paths, fixed-output derivations or floating-ca derivations).

Like #120316 this shouldn't cause any rebuild by default.

/cc @edolstra @ericson2314

---
GitHub: https://github.com/NixOS/nixpkgs/pull/120993
base-commit: 5c5ec0bff67f139944c7d17bfd20a983485e3927
