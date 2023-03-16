From: "weihanglo" <weihanglo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: fix overriding rust flags on musl
Date: Thu, 16 Mar 2023 21:48:47 +0000
Message-ID: <221413.c1472791091@nixpkgs.nixlore.dev>
In-Reply-To: <221413@nixpkgs.nixlore.dev>
References: <221413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221413#issuecomment-1472791091
X-GitHub-Login: weihanglo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cargo tries its best to merge TOML lists. Here is a super dirty one-liner to check.

```shell
CARGO_BUILD_RUSTFLAGS="--cfg foo" cargo +nightly -Zunstable-options config get build.rustflags --config 'build.rustflags=["--cfg", "bar"]'
```

Or you can `cargo new` a project to verify what I say.


Look into the source code. During the deserialization of `CARGO_` prefixed environment variables, it calls a method [`Config::get_env_list`](https://doc.rust-lang.org/nightly/nightly-rustc/cargo/util/config/struct.Config.html#method.get_env_list), which gets env as a list [if the config value from `.config.toml` file is also a list](https://github.com/rust-lang/cargo/blob/94394ebf2a6b6f1c1d6c160b48865a06e54d5f30/src/cargo/util/config/mod.rs#L715-L717).

Thus, I think @lovesegfault is correct.
