From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stork: 1.3.0 -> 1.4.0
Date: Tue, 01 Feb 2022 03:11:02 +0000
Message-ID: <157416.c1026437536@nixpkgs.nixlore.dev>
In-Reply-To: <157416@nixpkgs.nixlore.dev>
References: <157416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157416#issuecomment-1026437536
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gist.github.com/GrahamcOfBorg/cbcef5e910b752693cf81f11f2b5691f:

> value is a set while a list was expected

Changing `lib.optionals` to `lib.optional` should fix this. I just tried to build this via GitHub Actions (macos-latest): https://github.com/bobby285271/nixpkgs-test/runs/5015640321 And the next failure is:

```
error: linking with `/nix/store/hbjq4yw2w739zhvmdzxv0him6c1xjcjc-clang-wrapper-11.1.0/bin/cc` failed: exit status: 1
  |
  = note: "/nix/store/hbjq4yw2w739zhvmdzxv0him6c1xjcjc-clang-wrapper-11.1.0/bin/cc" "-m64" "-arch" "x86_64" "/private/tmp/nix-build-stork-1.4.0.drv-0/source/target/x86_64-apple-darwin/release/deps/stork-b355b04067a11372.stork.9ec2b307-cgu.0.rcgu.o" "-L" "/private/tmp/nix-build-stork-1.4.0.drv-0/source/target/x86_64-apple-darwin/release/deps" "-L" "/private/tmp/nix-build-stork-1.4.0.drv-0/source/target/release/deps" "-L" "/nix/store/48kk76b0jh8gywrnp14r4nlnil52zvcl-rustc-1.57.0/lib/rustlib/x86_64-apple-darwin/lib" "/nix/store/48kk76b0jh8gywrnp14r4nlnil52zvcl-rustc-1.57.0/lib/rustlib/x86_64-apple-darwin/lib/libcompiler_builtins-8fcd115ffa1f34e1.rlib" "-framework" "Security" "-framework" "CoreFoundation" "-lSystem" "-lresolv" "-lc" "-lm" "-liconv" "-L" "/nix/store/48kk76b0jh8gywrnp14r4nlnil52zvcl-rustc-1.57.0/lib/rustlib/x86_64-apple-darwin/lib" "-o" "/private/tmp/nix-build-stork-1.4.0.drv-0/source/target/x86_64-apple-darwin/release/deps/stork-b355b04067a11372" "-Wl,-dead_strip" "-nodefaultlibs"
  = note: Undefined symbols for architecture x86_64:
            "_SecTrustEvaluateWithError", referenced from:
                security_framework::trust::SecTrust::evaluate_with_error::h31ec7f025f278d0d in stork-b355b04067a11372.stork.9ec2b307-cgu.0.rcgu.o
          ld: symbol(s) not found for architecture x86_64
          clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
```

I have no idea how to fix this as I am also not darwin user :-(
