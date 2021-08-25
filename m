From: "chisui" <chisui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rustup requires wrong libc version
Date: Wed, 25 Aug 2021 23:05:47 +0000
Message-ID: <135714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135714
X-GitHub-Login: chisui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rustup tries to link against `libc-2.33`, but nixpkgs ships it with `libc-2.31`.

```sh
$ nix-shell -p rustup
$ rustup default stable
$ cargo init tmp
$ cd tmp
$ echo 'structopt = "0.3"' >> Cargo.toml
$ cargo buid
    Updating crates.io index
   Compiling version_check v0.9.3
   Compiling proc-macro2 v1.0.28
   Compiling unicode-xid v0.2.2
   Compiling syn v1.0.75
   Compiling libc v0.2.101
   Compiling unicode-width v0.1.8
   Compiling unicode-segmentation v1.8.0
   Compiling bitflags v1.3.2
   Compiling ansi_term v0.11.0
   Compiling vec_map v0.8.2
   Compiling strsim v0.8.0
   Compiling lazy_static v1.4.0
   Compiling textwrap v0.11.0
   Compiling proc-macro-error-attr v1.0.4
   Compiling proc-macro-error v1.0.4
   Compiling heck v0.3.3
   Compiling quote v1.0.9
   Compiling atty v0.2.14
   Compiling clap v2.33.3
error: /nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/libc.so.6: version `GLIBC_2.33' not found (required by /home/chisui/projects/tmp/target/debug/deps/libproc_macro_error_attr-f3dafd190825cd54.so)
   --> /home/chisui/.cargo/registry/src/github.com-1ecc6299db9ec823/proc-macro-error-1.0.4/src/lib.rs:284:9
    |
284 | pub use proc_macro_error_attr::proc_macro_error;
    |         ^^^^^^^^^^^^^^^^^^^^^

error: aborting due to previous error

error: could not compile `proc-macro-error`

To learn more, run the command again with --verbose.
warning: build failed, waiting for other jobs to finish...
error: build failed
```

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.57, NixOS, 21.05.2680.871e8c4d585 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-21.05.2680.871e8c4d585, nixpkgs-21.11pre307779.2457ddc9522"`
 - channels(chisui): `"home-manager, nixpkgs-21.11pre311289.503209808cd"`
 - nixpkgs: `/home/chisui/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/135714
