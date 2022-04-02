From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wasmtime: 0.21.0 -> 0.35.2
Date: Sat, 02 Apr 2022 22:28:57 +0000
Message-ID: <166965.c1086735005@nixpkgs.nixlore.dev>
In-Reply-To: <166965@nixpkgs.nixlore.dev>
References: <166965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166965#issuecomment-1086735005
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tested and this won't build for darwin. (The ci shows the failure if you are interested, but I'm afraid those are quite cryptic)
```
FAILED: obj/libv8_libbase.a
rm -f obj/libv8_libbase.a && "../../../../../../nix/store/cvz17hkb0wpbsyx58l4zcaamqs2bhlmz-clang-wrapper-11.1.0/bin/llvm-ar"  -r -c -s -D obj/libv8_libbase.a "@obj/libv8_libbase.a.rsp"
/bin/sh: ../../../../../../nix/store/cvz17hkb0wpbsyx58l4zcaamqs2bhlmz-clang-wrapper-11.1.0/bin/llvm-ar: No such file or directory
```

Could you change the platform to only linux ?

Also the ci fails on linux with the following 
```
failures:
    commands::compile::test::test_successful_compile
    commands::compile::test::test_x64_flags_compile
    commands::compile::test::test_x64_presets_compile

test result: FAILED. 16 passed; 3 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.05s
```
Could you mark those tests to be skipped ?
something like
```
  checkFlags = [
    # tries to make a network access
    "--skip=sinks::loki::tests::healthcheck_grafana_cloud"
  ];
```
(I just copied and pasted the relevant part from another test to give you an example in case you hadn't seen it. (more can be found in pkgs/tools/misc/vector/default.nix

oh and last but not least, thanks a lot for the PR!
