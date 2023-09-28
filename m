From: "meatcar" <meatcar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 1.36.0 -> 1.37.1
Date: Thu, 28 Sep 2023 01:37:52 +0000
Message-ID: <257617.c1738318979@nixpkgs.nixlore.dev>
In-Reply-To: <257617@nixpkgs.nixlore.dev>
References: <257617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257617#issuecomment-1738318979
X-GitHub-Login: meatcar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to get this PR to build deno, after adding

```nix
nativeBuildInputs = [
  installShellFiles
  cmake # for libz-ng-sys crate
];
PROTOC = "${protobuf}/bin/protoc"; # for deno_kv crate
```

I hit an error that's outside my expertise:
```
   ...
   Compiling deno v1.37.1 (/build/source/cli)
thread 'main' panicked at 'called `Option::unwrap()` on a `None` value', cargo-auditable/src/rustc_wrapper.rs:91:39
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
error: could not compile `deno` (bin "deno")
```
