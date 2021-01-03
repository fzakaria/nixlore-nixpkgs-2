From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: rkvm: Virtual KVM switch for Linux machines
Date: Sun, 03 Jan 2021 06:49:14 +0000
Message-ID: <108276.c753576780@nixpkgs.nixlore.dev>
In-Reply-To: <108276@nixpkgs.nixlore.dev>
References: <108276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108276#issuecomment-753576780
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good idea. Another weird one popped out though:

```
...
   Compiling bincode v1.3.1
   Compiling toml v0.5.8
error: failed to run custom build command for `input v0.2.0 (/build/source/input)`

Caused by:
  process didn't exit successfully: `/build/source/target/release/build/input-8e4ca7164380d3b7/build-script-build` (exit code: 101)
  --- stdout
  cargo:rerun-if-changed=glue/glue.h
  cargo:rustc-link-lib=evdev

  --- stderr
  /nix/store/2sykgd31iyfq537bhqd9y5irxksgyjhm-libevdev-1.10.0/include/libevdev-1.0/libevdev/libevdev.h:30:10: fatal error: 'linux/input.h' file not found
  /nix/store/2sykgd31iyfq537bhqd9y5irxksgyjhm-libevdev-1.10.0/include/libevdev-1.0/libevdev/libevdev.h:30:10: fatal error: 'linux/input.h' file not found, er>
  thread 'main' panicked at 'called `Result::unwrap()` on an `Err` value: ()', input/build.rs:21:10
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
error: build failed
```

Not sure what's up, since libevdev does not seem to actually come with that header file included... and from what I can tell ubuntu's libevdev-dev packages don't either??
