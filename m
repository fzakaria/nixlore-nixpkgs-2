From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3: splice python within python3Packages.callPackage
Date: Wed, 26 Jul 2023 23:37:42 +0000
Message-ID: <245475.c1652686302@nixpkgs.nixlore.dev>
In-Reply-To: <245475@nixpkgs.nixlore.dev>
References: <245475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245475#issuecomment-1652686302
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Argh, this breaks #212795 (`pkgsCross.aarch64-multiplatform.pythonPackages.cryptography`)

I should not have approved this.

@Artturin is it okay if I revert this and merge #212795 first?  It is more urgent, and has been waiting for a while now.

```
  --- stderr
  thread 'main' panicked at '
  Header expansion error:
  Error { kind: ToolExecError, message: "Command \"aarch64-unknown-linux-gnu-gcc\" \"-O3\" \"-ffunction-sections\" \"-fdata-sections\" \"-fPIC\" \"-m64\" \"-I\" \"/nix/store/hzf9qb3hi28awyibxfs6hp1zlv7lpwvx-openssl-aarch64-unknown-linux-gnu-3.0.9-dev/include\" \"-Wall\" \"-Wextra\" \"-E\" \"build/expando.c\" with args \"aarch64-unknown-linux-gnu-

  Failed to find OpenSSL development headers.

...

error: `cargo rustc --lib --message-format=json-render-diagnostics --manifest-path src/rust/Cargo.toml --target x86_64-unknown-linux-gnu --release -v --features 'pyo3/abi3-py36 pyo3/extension-module' -- --crate-type cdylib` failed with code 101
/nix/store/giycz6b15x39q4ffaabcjaimv3p57pis-stdenv-linux/setup: line 1596: pop_var_context: head of shell_variables not a function context

```
