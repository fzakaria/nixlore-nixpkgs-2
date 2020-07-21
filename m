From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: 1.44.1 -> 1.45.0
Date: Tue, 21 Jul 2020 14:59:21 +0000
Message-ID: <93364.c661913545@nixpkgs.nixlore.dev>
In-Reply-To: <93364@nixpkgs.nixlore.dev>
References: <93364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93364#issuecomment-661913545
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `rustfmt` is now broken: https://hydra.nixos.org/build/124188852
```
error: environment variable `CFG_RELEASE_CHANNEL` not defined
   --> /build/rustc-1.45.0-src/vendor/rustc-ap-rustc_attr/builtin.rs:655:27
    |
655 |             let channel = env!("CFG_RELEASE_CHANNEL");
    |                           ^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |
    = note: this error originates in a macro (in Nightly builds, run with -Z macro-backtrace for more info)

error: environment variable `CFG_RELEASE` not defined
   --> /build/rustc-1.45.0-src/vendor/rustc-ap-rustc_attr/builtin.rs:657:48
    |
657 |             let rustc_version = Version::parse(env!("CFG_RELEASE")).unwrap();
    |                                                ^^^^^^^^^^^^^^^^^^^
    |
    = note: this error originates in a macro (in Nightly builds, run with -Z macro-backtrace for more info)

error: aborting due to 2 previous errors
```
