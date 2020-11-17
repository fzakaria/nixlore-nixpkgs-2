From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cura: 4.7.1 -> 4.8.0
Date: Tue, 17 Nov 2020 17:48:17 +0000
Message-ID: <103941.c729093707@nixpkgs.nixlore.dev>
In-Reply-To: <103941@nixpkgs.nixlore.dev>
References: <103941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103941#issuecomment-729093707
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, did you change anything else in the last push?

Now `nixpkgs-review pr --checkout commit 103941` gets me a segfault on NixOS:

```
Program terminated with signal SIGSEGV, Segmentation fault.
#0  0x00007f1cba3e1f00 in ?? ()
   from /nix/store/kp6123kw78q7x8g5gbv6215sh7j0hs0k-python3.7-sip-4.19.24/lib/python3.7/site-packages/sip.so
warning: File "/nix/store/xbwr3krv4kkyv5h8ici7vkpnsx5w3cv3-gcc-9.3.0-lib/lib/libstdc++.so.6.0.28-gdb.py" auto-loading has been declined by your `auto-load safe-path' set to "$debugdir:$datadir/auto-load:/nix/store/vran8acwir59772hj4vscr7zribvp7l5-gcc-9.3.0-lib".
(gdb) bt
#0  0x00007f1cba3e1f00 in ?? () from /nix/store/kp6123kw78q7x8g5gbv6215sh7j0hs0k-python3.7-sip-4.19.24/lib/python3.7/site-packages/sip.so
#1  0x00007f1cba3e2c1c in ?? () from /nix/store/kp6123kw78q7x8g5gbv6215sh7j0hs0k-python3.7-sip-4.19.24/lib/python3.7/site-packages/sip.so
#2  0x00007f1cbaeaaa7d in PyInit_Arcus () from /nix/store/2y1gfczpqz1yjgwsx5hwbp1mnvjyj1js-python3.7-libarcus-4.8.0/lib/python3.7/site-packages/Arcus.so
#3  0x00007f1cc8790c3f in _PyImport_LoadDynamicModuleWithSpec () from /nix/store/cqh3nsk4z8lc960g8yqvz5nf2f6qx9v0-python3-3.8.6/lib/libpython3.8.so.1.0
#4  0x00007f1cc87904e5 in _imp_create_dynamic () from /nix/store/cqh3nsk4z8lc960g8yqvz5nf2f6qx9v0-python3-3.8.6/lib/libpython3.8.so.1.0
#5  0x00007f1cc86d0f47 in cfunction_vectorcall_FASTCALL () from /nix/store/cqh3nsk4z8lc960g8yqvz5nf2f6qx9v0-python3-3.8.6/lib/libpython3.8.so.1.0
#6  0x00007f1cc86ab1b0 in PyVectorcall_Call () from /nix/store/cqh3nsk4z8lc960g8yqvz5nf2f6qx9v0-python3-3.8.6/lib/libpython3.8.so.1.0
#7  0x00007f1cc8718504 in _PyEval_EvalFrameDefault () from /nix/store/cqh3nsk4z8lc960g8yqvz5nf2f6qx9v0-python3-3.8.6/lib/libpython3.8.so.1.0
#8  0x00007f1cc8711e81 in _PyEval_EvalCodeWithName () from /nix/store/cqh3nsk4z8lc960g8yqvz5nf2f6qx9v0-python3-3.8.6/lib/libpython3.8.so.1.0
#9  0x00007f1cc86aa5de in _PyFunction_Vectorcall () from /nix/store/cqh3nsk4z8lc960g8yqvz5nf2f6qx9v0-python3-3.8.6/lib/libpython3.8.so.1.0
#10 0x00007f1cc8717383 in _PyEval_EvalFrameDefault () from /nix/store/cqh3nsk4z8lc960g8yqvz5nf2f6qx9v0-python3-3.8.6/lib/libpython3.8.so.1.0
#11 0x00007f1cc86aa54a in _PyFunction_Vectorcall () from /nix/store/cqh3nsk4z8lc960g8yqvz5nf2f6qx9v0-python3-3.8.6/lib/libpython3.8.so.1.0
#12 0x00007f1cc8713228 in _PyEval_EvalFrameDefault () from /nix/store/cqh3nsk4z8lc960g8yqvz5nf2f6qx9v0-python3-3.8.6/lib/libpython3.8.so.1.0
#13 0x00007f1cc86aa54a in _PyFunction_Vectorcall () from /nix/store/cqh3nsk4z8lc960g8yqvz5nf2f6qx9v0-python3-3.8.6/lib/libpython3.8.so.1.0
#14 0x00007f1cc8712e33 in _PyEval_EvalFrameDefault () from /nix/store/cqh3nsk4z8lc960g8yqvz5nf2f6qx9v0-python3-3.8.6/lib/libpython3.8.so.1.0
#15 0x00007f1cc86aa54a in _PyFunction_Vectorcall () from /nix/store/cqh3nsk4z8lc960g8yqvz5nf2f6qx9v0-python3-3.8.6/lib/libpython3.8.so.1.0
#16 0x00007f1cc8712e33 in _PyEval_EvalFrameDefault () from /nix/store/cqh3nsk4z8lc960g8yqvz5nf2f6qx9v0-python3-3.8.6/lib/libpython3.8.so.1.0
#17 0x00007f1cc86aa54a in _PyFunction_Vectorcall () from /nix/store/cqh3nsk4z8lc960g8yqvz5nf2f6qx9v0-python3-3.8.6/lib/libpython3.8.so.1.0
#18 0x00007f1cc8712e33 in _PyEval_EvalFrameDefault () from /nix/store/cqh3nsk4z8lc960g8yqvz5nf2f6qx9v0-python3-3.8.6/lib/libpython3.8.so.1.0
#19 0x00007f1cc86aa54a in _PyFunction_Vectorcall () from /nix/store/cqh3nsk4z8lc960g8yqvz5nf2f6qx9v0-python3-3.8.6/lib/libpython3.8.so.1.0
#20 0x00007f1cc86aa178 in object_vacall () from /nix/store/cqh3nsk4z8lc960g8yqvz5nf2f6qx9v0-python3-3.8.6/lib/libpython3.8.so.1.0
#21 0x00007f1cc86ab3e1 in _PyObject_CallMethodIdObjArgs () from /nix/store/cqh3nsk4z8lc960g8yqvz5nf2f6qx9v0-python3-3.8.6/lib/libpython3.8.so.1.0
#22 0x00007f1cc872b7c4 in PyImport_ImportModuleLevelObject () from /nix/store/cqh3nsk4z8lc960g8yqvz5nf2f6qx9v0-python3-3.8.6/lib/libpython3.8.so.1.0
#23 0x00007f1cc87168ac in _PyEval_EvalFrameDefault () from /nix/store/cqh3nsk4z8lc960g8yqvz5nf2f6qx9v0-python3-3.8.6/lib/libpython3.8.so.1.0
#24 0x00007f1cc8711e81 in _PyEval_EvalCodeWithName () from /nix/store/cqh3nsk4z8lc960g8yqvz5nf2f6qx9v0-python3-3.8.6/lib/libpython3.8.so.1.0
#25 0x00007f1cc8711b83 in PyEval_EvalCodeEx () from /nix/store/cqh3nsk4z8lc960g8yqvz5nf2f6qx9v0-python3-3.8.6/lib/libpython3.8.so.1.0
#26 0x00007f1cc87886ab in PyEval_EvalCode () from /nix/store/cqh3nsk4z8lc960g8yqvz5nf2f6qx9v0-python3-3.8.6/lib/libpython3.8.so.1.0
#27 0x00007f1cc87994b8 in run_eval_code_obj () from /nix/store/cqh3nsk4z8lc960g8yqvz5nf2f6qx9v0-python3-3.8.6/lib/libpython3.8.so.1.0
#28 0x00007f1cc8799453 in run_mod () from /nix/store/cqh3nsk4z8lc960g8yqvz5nf2f6qx9v0-python3-3.8.6/lib/libpython3.8.so.1.0
#29 0x00007f1cc8665140 in PyRun_FileExFlags () from /nix/store/cqh3nsk4z8lc960g8yqvz5nf2f6qx9v0-python3-3.8.6/lib/libpython3.8.so.1.0
#30 0x00007f1cc8664f13 in PyRun_SimpleFileExFlags () from /nix/store/cqh3nsk4z8lc960g8yqvz5nf2f6qx9v0-python3-3.8.6/lib/libpython3.8.so.1.0
#31 0x00007f1cc87a1386 in Py_RunMain () from /nix/store/cqh3nsk4z8lc960g8yqvz5nf2f6qx9v0-python3-3.8.6/lib/libpython3.8.so.1.0
#32 0x00007f1cc87a0cf9 in Py_BytesMain () from /nix/store/cqh3nsk4z8lc960g8yqvz5nf2f6qx9v0-python3-3.8.6/lib/libpython3.8.so.1.0
#33 0x00007f1cc81a8dbd in __libc_start_main () from /nix/store/2wrfwfdpklhaqhjxgq6yd257cagdxgph-glibc-2.32/lib/libc.so.6
#34 0x000000000040107a in _start ()
```
