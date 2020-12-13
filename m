From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgsCross.spidermonkey_78: error[E0463]: can't find crate for `std` in rust hello world check
Date: Sun, 13 Dec 2020 07:37:12 +0000
Message-ID: <106805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106805
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

Fails with
```
DEBUG: Creating `/build/conftest31nhza6s.rs` with content:
DEBUG: | pub extern fn hello() { println!("Hello world"); }
DEBUG: Executing: `/nix/store/wgy1kkbzi0ccm5zavxsnf9rhrhzlv30h-rustc-1.48.0/bin/rustc --crate-type staticlib --target=x86_64-unknown-linux-gnu -o /build/conftest1tt_fg6h.rlib /build/conftest31nhza6s.rs`
DEBUG: The command returned non-zero exit status 1.
DEBUG: Its error output was:
DEBUG: | error[E0463]: can't find crate for `std`
DEBUG: |
DEBUG: | error: aborting due to previous error
DEBUG: |
DEBUG: | For more information about this error, try `rustc --explain E0463`.
ERROR: Cannot compile for x86_64-unknown-linux-gnu with /nix/store/wgy1kkbzi0ccm5zavxsnf9rhrhzlv30h-rustc-1.48.0/bin/rustc
The target may be unsupported, or you may not have
a rust std library for that target installed. Try:

  rustup target add x86_64-unknown-linux-gnu
```
**To Reproduce**
Steps to reproduce the behavior:
`nix-build -A pkgsCross.armv7l-hf-multiplatform.spidermonkey_78`

**Additional context**
Add any other context about the problem here.

https://github.com/NixOS/nixpkgs/issues/106759

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/106805
