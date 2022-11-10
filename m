From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzz: 5.2.0 -> 5.3.1
Date: Thu, 10 Nov 2022 16:49:24 +0000
Message-ID: <197394.c1310588622@nixpkgs.nixlore.dev>
In-Reply-To: <197394@nixpkgs.nixlore.dev>
References: <197394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197394#issuecomment-1310588622
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin fails due to:
```
Checking that /private/tmp/nix-build-harfbuzz-5.3.1.drv-0/harfbuzz-5.3.1/build/src/libharfbuzz-subset.dylib has the same symbol list as /private/tmp/nix-build-harfbuzz-5.3.1.drv-0/harfbuzz-5.3.1/build/src/harfbuzz-subset.def
***
---
***************
*** 1,4 ****
--- 1,5 ----
  EXPORTS
+ __ZZN23hb_subset_accelerator_t13user_data_keyEvE3key
  hb_subset_input_create_or_fail
  hb_subset_input_destroy
  hb_subset_input_get_flags
```
Curiously there is also a warning earlier in the build where `nm` is invoked wrong:
```
[56/278] Generating symbol file src/libharfbuzz.0.dylib.p/libharfbuzz.0.dylib.symbols
WARNING: ['nm'] does not work. Relinking will always happen on source changes.
error: nm: invalid argument --
Usage: nm [-agnopruUmxjlfAP[s segname sectname] [-] [-t format] [[-arch <arch_flag>] ...] [file ...]
```
