From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: terraform: override* attributes do not work on result of terraform.withPlugins
Date: Tue, 08 Feb 2022 13:50:43 +0000
Message-ID: <158620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158620
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Our Terraform infrastructure supports bundling a Terraform binary with a bunch of providers, e.g. `terraform.withPlugins(p: [ p.null ];)` would create a Terraform binary wrapped to have access to the `null` provider.

The resulting derivation after calling `withPlugins` has the standard `override*` attributes, however they don't actually do anything.

### Steps To Reproduce
```nix
with import <nixpkgs> { };

let
  original = terraform.withPlugins(p: [ p.null ]);

  overridden = original.overrideAttrs(_: {
    newAttribute = "hello!";
  });

in
overridden.newAttribute

# =>
#
# Loading 'test.nix'...
# error: attribute 'newAttribute' missing, at /persist/tazjin/nixpkgs/test.nix:10:1
```
### Expected behavior

The new `newAttribute` attribute should be present on the overridden derivation.

FWIW, it seems like this overriding mechanism was added with Terraform 0.10 and not touched since.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/158620
