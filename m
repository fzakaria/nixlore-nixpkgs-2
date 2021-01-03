From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rkvm: init at ...
Date: Sun, 03 Jan 2021 07:25:16 +0000
Message-ID: <108288.c753579495@nixpkgs.nixlore.dev>
In-Reply-To: <108288@nixpkgs.nixlore.dev>
References: <108288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108288#issuecomment-753579495
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the version I just pushed, this is the trailing result of `nix build -L .#rkvm`:

```
rkvm-unstable-ec404c69> error: failed to run custom build command for `input v0.2.0 (/build/source/input)`
rkvm-unstable-ec404c69> Caused by:
rkvm-unstable-ec404c69>   process didn't exit successfully: `/build/source/target/release/build/input-8e4ca7164380d3b7/build-script-build` (exit code: 101)
rkvm-unstable-ec404c69>   --- stdout
rkvm-unstable-ec404c69>   cargo:rerun-if-changed=glue/glue.h
rkvm-unstable-ec404c69>   cargo:rustc-link-lib=evdev
rkvm-unstable-ec404c69>   --- stderr
rkvm-unstable-ec404c69>   /nix/store/0avnch9kw2il7xqssha6ahxx03i38xi9-linux-headers-5.9.8/include/linux/input.h:13:10: fatal error: 'sys/time.h' file not found
rkvm-unstable-ec404c69>   /nix/store/0avnch9kw2il7xqssha6ahxx03i38xi9-linux-headers-5.9.8/include/linux/input.h:13:10: fatal error: 'sys/time.h' file not found, err: true
rkvm-unstable-ec404c69>   thread 'main' panicked at 'called `Result::unwrap()` on an `Err` value: ()', input/build.rs:21:10
rkvm-unstable-ec404c69>   note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
rkvm-unstable-ec404c69> warning: build failed, waiting for other jobs to finish...
rkvm-unstable-ec404c69> error: build failed
```
