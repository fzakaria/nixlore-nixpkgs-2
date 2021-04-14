From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rust crate builder ignores `cargo:rustc` directives from build.rs
Date: Wed, 14 Apr 2021 00:15:52 +0000
Message-ID: <119382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119382
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Originally filed on https://github.com/kolloch/crate2nix/issues/180

Let's say we have a build.rs that looks a bit like this:

```rust
fn main() {
  …
  println!("cargo:rustc-link-lib=static=foo");
  …
```

When we run cargo build on this package, it's going to first build the `build.rs` file and run it. It will then build the rest of the project.

However, in this case, `cargo` sees the `cargo:rustc-link-lib=static=foo` and when building the rest of the project, it's going to pass `-l static=foo` to `rustc`.

The builder from crate2nix however just ignores it.

We can't work-around it with something like `extraRustcOpts` as those will apply during build of `build.rs` too: if we're creating the `foo` static library in `build.rs` however, it is not available.

**To Reproduce**
Steps to reproduce the behavior:
1. Create a basic crate
2. Make build.rs and in main emit any of the https://doc.rust-lang.org/cargo/reference/build-scripts.html#outputs-of-the-build-script directives
3. See that it doesn't get applied when the rest of the crate gets built

**Expected behavior**
We should detect and honour directives from build.rs stage.


**Additional context**

I was able to work-around via hard-coding with something like
```
extraLinkFlags = [ "-l" "static=foo" ];
```
though this obviously only works in very limited set of circumstances.

**Notify maintainers**
@danieldk 

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.26, NixOS, 21.05.git.83c63225fed (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-17.09.3269.14f9ee66e63"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

The channel above is unrelated, I'm using very recent nixpkgs w.r.t. this ticket.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119382
