From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: fix enableOptimizations with clang
Date: Wed, 01 Jun 2022 08:36:46 +0000
Message-ID: <164174.c1143291548@nixpkgs.nixlore.dev>
In-Reply-To: <164174@nixpkgs.nixlore.dev>
References: <164174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164174#issuecomment-1143291548
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm the PGO build using llvm11 stdenv works now. I tested `python3.override { stdenv = clangStdenv; enableOptimizations = true; }` on x86_64-linux.

```
# Next, run the profile task to generate the profile information.
make run_profile_task
make[1]: Entering directory '/build/Python-3.10.4'
LLVM_PROFILE_FILE="code-%p.profclangr" LD_LIBRARY_PATH=/build/Python-3.10.4 ./python -m test --pgo --timeout=1200 || true
0:00:00 load avg: 3.20 Run tests sequentially (timeout: 20 min)
0:00:00 load avg: 3.20 [ 1/44] test_array
0:00:00 load avg: 3.20 [ 2/44] test_base64
0:00:00 load avg: 3.20 [ 3/44] test_binascii -- test_base64 failed (env changed)
0:00:00 load avg: 3.20 [ 4/44] test_binop
0:00:00 load avg: 3.20 [ 5/44] test_bisect
0:00:00 load avg: 3.20 [ 6/44] test_bytes
0:00:02 load avg: 3.20 [ 7/44] test_bz2 -- test_bytes failed (env changed)
0:00:03 load avg: 3.20 [ 8/44] test_cmath
0:00:03 load avg: 3.20 [ 9/44] test_codecs
0:00:04 load avg: 3.03 [10/44] test_collections
0:00:05 load avg: 3.03 [11/44] test_complex
0:00:05 load avg: 3.03 [12/44] test_dataclasses
0:00:05 load avg: 3.03 [13/44] test_datetime
0:00:08 load avg: 3.03 [14/44] test_decimal
0:00:11 load avg: 2.86 [15/44] test_difflib
0:00:11 load avg: 2.86 [16/44] test_embed
test test_embed failed
0:00:15 load avg: 2.79 [17/44] test_float -- test_embed failed (4 failures)
0:00:15 load avg: 2.79 [18/44] test_fstring
0:00:15 load avg: 2.79 [19/44] test_functools
0:00:16 load avg: 2.79 [20/44] test_generators
0:00:16 load avg: 2.79 [21/44] test_hashlib
0:00:16 load avg: 2.79 [22/44] test_heapq
0:00:17 load avg: 2.79 [23/44] test_int
0:00:17 load avg: 2.79 [24/44] test_itertools
0:00:18 load avg: 2.79 [25/44] test_json
0:00:20 load avg: 2.73 [26/44] test_long -- test_json failed (env changed)
0:00:22 load avg: 2.73 [27/44] test_lzma
0:00:22 load avg: 2.73 [28/44] test_math
0:00:24 load avg: 2.59 [29/44] test_memoryview
0:00:24 load avg: 2.59 [30/44] test_operator
0:00:24 load avg: 2.59 [31/44] test_ordered_dict
0:00:25 load avg: 2.59 [32/44] test_patma
0:00:25 load avg: 2.59 [33/44] test_pickle
0:00:29 load avg: 2.54 [34/44] test_pprint
0:00:29 load avg: 2.54 [35/44] test_re
0:00:29 load avg: 2.54 [36/44] test_set
0:00:32 load avg: 2.54 [37/44] test_sqlite
0:00:34 load avg: 2.54 [38/44] test_statistics -- test_sqlite failed (env changed)
0:00:35 load avg: 2.50 [39/44] test_struct
0:00:35 load avg: 2.50 [40/44] test_tabnanny -- test_struct failed (env changed)
0:00:35 load avg: 2.50 [41/44] test_time -- test_tabnanny failed (env changed)
0:00:38 load avg: 2.50 [42/44] test_unicode
0:00:39 load avg: 2.38 [43/44] test_xml_etree -- test_unicode failed (env changed)
0:00:39 load avg: 2.38 [44/44] test_xml_etree_c

Total duration: 40.0 sec
Tests result: FAILURE
make[1]: Leaving directory '/build/Python-3.10.4'
make build_all_merge_profile
make[1]: Entering directory '/build/Python-3.10.4'
/nix/store/1zy8n51d4i0nfyxnb9ramwcmrd7mjz45-llvm-11.1.0/bin/llvm-profdata merge -output=code.profclangd *.profclangr
make[1]: Leaving directory '/build/Python-3.10.4'
# Remove profile generation binary since we are done with it.
make clean-retain-profile
```

(Updating benchmark data, since I was comparing the wrong python build)
