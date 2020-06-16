From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/pam: assemble via the module system
Date: Tue, 16 Jun 2020 21:21:59 +0000
Message-ID: <90640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90640
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixos/modules/security/pam.nix` contains a huge monolith of pam configuration.

This can be described in a more composable way by using the module system to assemble this configuration file, similar to [how it was done with the `nss` module](https://github.com/NixOS/nixpkgs/pull/85998)

While doing this, we'd need to determine a concept on how things should be ordered, taking into account different stages of the authentication process.

Helpful pointers:
 - http://www.rjsystems.nl/en/2100-pam-debian.php
 - https://manpages.debian.org/stretch/libpam-runtime/pam-auth-update.8.en.html

---
GitHub: https://github.com/NixOS/nixpkgs/issues/90640
