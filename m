From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `security.wrappers` pull in c compiler even if it's not needed
Date: Wed, 29 Dec 2021 09:06:35 +0000
Message-ID: <152570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152570
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When enabling apparmor on a nixos system, eg. via the `hardened` profile, the `security.wrappers` pull in the `stdenv`s [c compiler](https://github.com/NixOS/nixpkgs/blob/0699530f08290f34c532beedd66046825d9756fa/nixos/modules/security/wrappers/default.nix#L247) by default.
When deploying to a server via eg. `nixops` where the build machine is not the equivalent to the runtime machine, this is most certainly undesirable as a functionioning C compiler is probably the last thing you'd expect to be installed on a hardened server.

### Notify maintainers
@ju1m

---
GitHub: https://github.com/NixOS/nixpkgs/issues/152570
