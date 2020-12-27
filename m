From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpy: unbreak on python3.9
Date: Sun, 27 Dec 2020 23:18:29 +0000
Message-ID: <107653.c751527547@nixpkgs.nixlore.dev>
In-Reply-To: <107653@nixpkgs.nixlore.dev>
References: <107653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107653#issuecomment-751527547
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 107653` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- python37Packages.gpy
- python37Packages.gpyopt
- python38Packages.gpy
- python38Packages.gpyopt
- python39Packages.gpy
- python39Packages.gpyopt

  3 packages built:

- python37Packages.paramz
- python38Packages.paramz
- python39Packages.paramz
```
running install tests
..........................................F.... /nix/store/v2hbg74iv430p0s6qjlfifr3qfnx48az-python3.7-paramz-0.9.5/lib/python3.7/site-packages/paramz/transformations.py:111: RuntimeWarning:overflow encountered in expm1
... /private/tmp/nix-build-python3.7-GPy-1.9.9.drv-0/GPy-1.9.9/GPy/core/gp.py:87: UserWarning:Your kernel has a different input dimension 1 then the given X dimension 2. Be very sure this is what you want and you have not forgotten to set the right input dimenion in your kernel
............... /private/tmp/nix-build-python3.7-GPy-1.9.9.drv-0/GPy-1.9.9/GPy/core/gp.py:87: UserWarning:Your kernel has a different input dimension 4 then the given X dimension 5. Be very sure this is what you want and you have not forgotten to set the right input dimenion in your kernel
............... /private/tmp/nix-build-python3.7-GPy-1.9.9.drv-0/GPy-1.9.9/GPy/util/warping_functions.py:142: RuntimeWarning:overflow encountered in cosh
 /private/tmp/nix-build-python3.7-GPy-1.9.9.drv-0/GPy-1.9.9/GPy/util/warping_functions.py:143: RuntimeWarning:overflow encountered in cosh
 /private/tmp/nix-build-python3.7-GPy-1.9.9.drv-0/GPy-1.9.9/GPy/util/warping_functions.py:144: RuntimeWarning:overflow encountered in cosh
 /private/tmp/nix-build-python3.7-GPy-1.9.9.drv-0/GPy-1.9.9/GPy/util/warping_functions.py:152: RuntimeWarning:overflow encountered in cosh
 /private/tmp/nix-build-python3.7-GPy-1.9.9.drv-0/GPy-1.9.9/GPy/util/warping_functions.py:153: RuntimeWarning:overflow encountered in cosh
2020-12-27 23:14:04.684 python3.7[73656:16254334] *** Terminating app due to uncaught exception 'NSInternalInconsistencyException', reason: 'Critical error: required built-in appearance SystemAppearance not found'
*** First throw call stack:
(
	0   CoreFoundation                      0x00007fff32e82727 __exceptionPreprocess + 250
	1   libobjc.A.dylib                     0x00007fff6bd8aa9e objc_exception_throw + 48
	2   CoreFoundation                      0x00007fff32e82585 +[NSException raise:format:] + 181
	3   libdispatch.dylib                   0x00007fff6ced1658 _dispatch_client_callout + 8
	4   libdispatch.dylib                   0x00007fff6ced27de _dispatch_once_callout + 20
	5   AppKit                              0x00007fff3002bfda +[NSAppearance _initializeCoreUI] + 35
	6   AppKit                              0x00007fff3005137d +[NSAppearance _aquaAppearance] + 51
	7   AppKit                              0x00007fff3002b964 +[NSAppearance appearanceNamed:] + 21
	8   AppKit                              0x00007fff3002b6b3 _NSAppearanceCurrentSystemAppearance + 178
	9   AppKit                              0x00007fff3002b486 -[NSSystemAppearanceProxy init] + 81
	10  AppKit                              0x00007fff3002b42c __38+[NSSystemAppearanceProxy systemProxy]_block_invoke + 24
	11  libdispatch.dylib                   0x00007fff6ced1658 _dispatch_client_callout + 8
	12  libdispatch.dylib                   0x00007fff6ced27de _dispatch_once_callout + 20
	13  AppKit                              0x00007fff3002b412 +[NSSystemAppearanceProxy systemProxy] + 42
	14  AppKit                              0x00007fff3002b3be -[NSApplication(NSApplicationAppearance_Internal) _registerForAppearanceNotifications] + 34
	15  AppKit                              0x00007fff30028ee5 -[NSApplication init] + 669
	16  AppKit                              0x00007fff300289e9 +[NSApplication sharedApplication] + 123
	17  _macosx.cpython-37m-darwin.so       0x000000010c9e9f89 FigureCanvas_new + 57
	18  libpython3.7m.dylib                 0x0000000107a6270c type_call + 44
	19  libpython3.7m.dylib                 0x0000000107a0ed21 _PyObject_FastCallKeywords + 577
	20  libpython3.7m.dylib                 0x0000000107aeb435 call_function + 789
	21  libpython3.7m.dylib                 0x0000000107ae7f83 _PyEval_EvalFrameDefault + 29171
	22  libpython3.7m.dylib                 0x0000000107a0f3fd function_code_fastcall + 253
	23  libpython3.7m.dylib                 0x0000000107aeb449 call_function + 809
	24  libpython3.7m.dylib                 0x0000000107ae7f83 _PyEval_EvalFrameDefault + 29171
	25  libpython3.7m.dylib                 0x0000000107aec1a5 _PyEval_EvalCodeWithName + 2981
	26  libpython3.7m.dylib                 0x0000000107a0e995 _PyFunction_FastCallDict + 501
	27  libpython3.7m.dylib                 0x0000000107a0ffb6 _PyObject_Call_Prepend + 150
	28  libpython3.7m.dylib                 0x0000000107a0f028 PyObject_Call + 136
	29  libpython3.7m.dylib                 0x0000000107ae829f _PyEval_EvalFrameDefault + 29967
	30  libpython3.7m.dylib                 0x0000000107aec1a5 _PyEval_EvalCodeWithName + 2981
	31  libpython3.7m.dylib                 0x0000000107a0e995 _PyFunction_FastCallDict + 501
	32  libpython3.7m.dylib                 0x0000000107ae829f _PyEval_EvalFrameDefault + 29967
	33  libpython3.7m.dylib                 0x0000000107aec1a5 _PyEval_EvalCodeWithName + 2981
	34  libpython3.7m.dylib                 0x0000000107a0e995 _PyFunction_FastCallDict + 501
	35  libpython3.7m.dylib                 0x0000000107ae829f _PyEval_EvalFrameDefault + 29967
	36  libpython3.7m.dylib                 0x0000000107aec1a5 _PyEval_EvalCodeWithName + 2981
	37  libpython3.7m.dylib                 0x0000000107a0eec6 _PyFunction_FastCallKeywords + 230
	38  libpython3.7m.dylib                 0x0000000107aeb449 call_function + 809
	39  libpython3.7m.dylib                 0x0000000107ae7f63 _PyEval_EvalFrameDefault + 29139
	40  libpython3.7m.dylib                 0x0000000107aec1a5 _PyEval_EvalCodeWithName + 2981
	41  libpython3.7m.dylib                 0x0000000107a0e995 _PyFunction_FastCallDict + 501
	42  libpython3.7m.dylib                 0x0000000107a0ffb6 _PyObject_Call_Prepend + 150
	43  libpython3.7m.dylib                 0x0000000107a0f028 PyObject_Call + 136
	44  libpython3.7m.dylib                 0x0000000107ae829f _PyEval_EvalFrameDefault + 29967
	45  libpython3.7m.dylib                 0x0000000107aec1a5 _PyEval_EvalCodeWithName + 2981
	46  libpython3.7m.dylib                 0x0000000107a0eec6 _PyFunction_FastCallKeywords + 230
	47  libpython3.7m.dylib                 0x0000000107aeb449 call_function + 809
	48  libpython3.7m.dylib                 0x0000000107ae7f63 _PyEval_EvalFrameDefault + 29139
	49  libpython3.7m.dylib                 0x0000000107aec1a5 _PyEval_EvalCodeWithName + 2981
	50  libpython3.7m.dylib                 0x0000000107a0eec6 _PyFunction_FastCallKeywords + 230
	51  libpython3.7m.dylib                 0x0000000107aeb449 call_function + 809
	52  libpython3.7m.dylib                 0x0000000107ae802e _PyEval_EvalFrameDefault + 29342
	53  libpython3.7m.dylib                 0x0000000107aec1a5 _PyEval_EvalCodeWithName + 2981
	54  libpython3.7m.dylib                 0x0000000107a0e995 _PyFunction_FastCallDict + 501
	55  libpython3.7m.dylib                 0x0000000107a0ffb6 _PyObject_Call_Prepend + 150
	56  libpython3.7m.dylib                 0x0000000107a0f028 PyObject_Call + 136
	57  libpython3.7m.dylib                 0x0000000107ae829f _PyEval_EvalFrameDefault + 29967
	58  libpython3.7m.dylib                 0x0000000107aec1a5 _PyEval_EvalCodeWithName + 2981
	59  libpython3.7m.dylib                 0x0000000107a0e995 _PyFunction_FastCallDict + 501
	60  libpython3.7m.dylib                 0x0000000107a0ffb6 _PyObject_Call_Prepend + 150
	61  libpython3.7m.dylib                 0x0000000107a65d2b slot_tp_call + 171
	62  libpython3.7m.dylib                 0x0000000107a0ed21 _PyObject_FastCallKeywords + 577
	63  libpython3.7m.dylib                 0x0000000107aeb435 call_function + 789
	64  libpython3.7m.dylib                 0x0000000107ae802e _PyEval_EvalFrameDefault + 29342
	65  libpython3.7m.dylib                 0x0000000107a0f3fd function_code_fastcall + 253
	66  libpython3.7m.dylib                 0x0000000107aeb449 call_function + 809
	67  libpython3.7m.dylib                 0x0000000107ae7f63 _PyEval_EvalFrameDefault + 29139
	68  libpython3.7m.dylib                 0x0000000107a0f3fd function_code_fastcall + 253
	69  libpython3.7m.dylib                 0x0000000107a0ffb6 _PyObject_Call_Prepend + 150
	70  libpython3.7m.dylib                 0x0000000107a0f028 PyObject_Call + 136
	71  libpython3.7m.dylib                 0x0000000107ae829f _PyEval_EvalFrameDefault + 29967
	72  libpython3.7m.dylib                 0x0000000107aec1a5 _PyEval_EvalCodeWithName + 2981
	73  libpython3.7m.dylib                 0x0000000107a0e995 _PyFunction_FastCallDict + 501
	74  libpython3.7m.dylib                 0x0000000107a0ffb6 _PyObject_Call_Prepend + 150
	75  libpython3.7m.dylib                 0x0000000107a65d2b slot_tp_call + 171
	76  libpython3.7m.dylib                 0x0000000107a0ed21 _PyObject_FastCallKeywords + 577
	77  libpython3.7m.dylib                 0x0000000107aeb435 call_function + 789
	78  libpython3.7m.dylib                 0x0000000107ae802e _PyEval_EvalFrameDefault + 29342
	79  libpython3.7m.dylib                 0x0000000107a0f3fd function_code_fastcall + 253
	80  libpython3.7m.dylib                 0x0000000107a0ffb6 _PyObject_Call_Prepend + 150
	81  libpython3.7m.dylib                 0x0000000107a0f028 PyObject_Call + 136
	82  libpython3.7m.dylib                 0x0000000107ae829f _PyEval_EvalFrameDefault + 29967
	83  libpython3.7m.dylib                 0x0000000107aec1a5 _PyEval_EvalCodeWithName + 2981
	84  libpython3.7m.dylib                 0x0000000107a0e995 _PyFunction_FastCallDict + 501
	85  libpython3.7m.dylib                 0x0000000107a0ffb6 _PyObject_Call_Prepend + 150
	86  libpython3.7m.dylib                 0x0000000107a65d2b slot_tp_call + 171
	87  libpython3.7m.dylib                 0x0000000107a0ed21 _PyObject_FastCallKeywords + 577
	88  libpython3.7m.dylib                 0x0000000107aeb435 call_function + 789
	89  libpython3.7m.dylib                 0x0000000107ae802e _PyEval_EvalFrameDefault + 29342
	90  libpython3.7m.dylib                 0x0000000107a0f3fd function_code_fastcall + 253
	91  libpython3.7m.dylib                 0x0000000107a0ffb6 _PyObject_Call_Prepend + 150
	92  libpython3.7m.dylib                 0x0000000107a0f028 PyObject_Call + 136
	93  libpython3.7m.dylib                 0x0000000107ae829f _PyEval_EvalFrameDefault + 29967
	94  libpython3.7m.dylib                 0x0000000107aec1a5 _PyEval_EvalCodeWithName + 2981
	95  libpython3.7m.dylib                 0x0000000107a0e995 _PyFunction_FastCallDict + 501
	96  libpython3.7m.dylib                 0x0000000107a0ffb6 _PyObject_Call_Prepend + 150
	97  libpython3.7m.dylib                 0x0000000107a65d2b slot_tp_call + 171
	98  libpython3.7m.dylib                 0x0000000107a0ed21 _PyObject_FastCallKeywords + 577
	99  libpython3.7m.dylib                 0x0000000107aeb435 call_function + 789
	100 libpython3.7m.dylib                 0x0000000107ae802e _PyEval_EvalFrameDefault + 29342
	101 libpython3.7m.dylib                 0x0000000107a0f3fd function_code_fastcall + 253
	102 libpython3.7m.dylib                 0x0000000107a0ffb6 _PyObject_Call_Prepend + 150
	103 libpython3.7m.dylib                 0x0000000107a0f028 PyObject_Call + 136
	104 libpython3.7m.dylib                 0x0000000107ae829f _PyEval_EvalFrameDefault + 29967
	105 libpython3.7m.dylib                 0x0000000107aec1a5 _PyEval_EvalCodeWithName + 2981
	106 libpython3.7m.dylib                 0x0000000107a0e995 _PyFunction_FastCallDict + 501
	107 libpython3.7m.dylib                 0x0000000107a0ffb6 _PyObject_Call_Prepend + 150
	108 libpython3.7m.dylib                 0x0000000107a65d2b slot_tp_call + 171
	109 libpython3.7m.dylib                 0x0000000107a0ed21 _PyObject_FastCallKeywords + 577
	110 libpython3.7m.dylib                 0x0000000107aeb435 call_function + 789
	111 libpython3.7m.dylib                 0x0000000107ae802e _PyEval_EvalFrameDefault + 29342
	112 libpython3.7m.dylib                 0x0000000107a0f3fd function_code_fastcall + 253
	113 libpython3.7m.dylib                 0x0000000107a0ffb6 _PyObject_Call_Prepend + 150
	114 libpython3.7m.dylib                 0x0000000107a0f028 PyObject_Call + 136
	115 libpython3.7m.dylib                 0x0000000107ae829f _PyEval_EvalFrameDefault + 29967
	116 libpython3.7m.dylib                 0x0000000107aec1a5 _PyEval_EvalCodeWithName + 2981
	117 libpython3.7m.dylib                 0x0000000107a0e995 _PyFunction_FastCallDict + 501
	118 libpython3.7m.dylib                 0x0000000107a0ffb6 _PyObject_Call_Prepend + 150
	119 libpython3.7m.dylib                 0x0000000107a65d2b slot_tp_call + 171
	120 libpython3.7m.dylib                 0x0000000107a0ed21 _PyObject_FastCallKeywords + 577
	121 libpython3.7m.dylib                 0x0000000107aeb435 call_function + 789
	122 libpython3.7m.dylib                 0x0000000107ae802e _PyEval_EvalFrameDefault + 29342
	123 libpython3.7m.dylib                 0x0000000107a0f3fd function_code_fastcall + 253
	124 libpython3.7m.dylib                 0x0000000107a0ffb6 _PyObject_Call_Prepend + 150
	125 libpython3.7m.dylib                 0x0000000107a0f028 PyObject_Call + 136
	126 libpython3.7m.dylib                 0x0000000107ae829f _PyEval_EvalFrameDefault + 29967
	127 libpython3.7m.dylib                 0x0000000107aec1a5 _PyEval_EvalCodeWithName + 2981
	128 libpython3.7m.dylib                 0x0000000107a0e995 _PyFunction_FastCallDict + 501
	129 libpython3.7m.dylib                 0x0000000107a0ffb6 _PyObject_Call_Prepend + 150
	130 libpython3.7m.dylib                 0x0000000107a65d2b slot_tp_call + 171
	131 libpython3.7m.dylib                 0x0000000107a0ed21 _PyObject_FastCallKeywords + 577
	132 libpython3.7m.dylib                 0x0000000107aeb435 call_function + 789
	133 libpython3.7m.dylib                 0x0000000107ae802e _PyEval_EvalFrameDefault + 29342
	134 libpython3.7m.dylib                 0x0000000107a0f3fd function_code_fastcall + 253
	135 libpython3.7m.dylib                 0x0000000107aeb449 call_function + 809
	136 libpython3.7m.dylib                 0x0000000107ae7f63 _PyEval_EvalFrameDefault + 29139
	137 libpython3.7m.dylib                 0x0000000107a0f3fd function_code_fastcall + 253
	138 libpython3.7m.dylib                 0x0000000107aeb449 call_function + 809
	139 libpython3.7m.dylib                 0x0000000107ae7f63 _PyEval_EvalFrameDefault + 29139
	140 libpython3.7m.dylib                 0x0000000107aec1a5 _PyEval_EvalCodeWithName + 2981
	141 libpython3.7m.dylib                 0x0000000107a0e995 _PyFunction_FastCallDict + 501
	142 libpython3.7m.dylib                 0x0000000107ae829f _PyEval_EvalFrameDefault + 29967
	143 libpython3.7m.dylib                 0x0000000107aec1a5 _PyEval_EvalCodeWithName + 2981
	144 libpython3.7m.dylib                 0x0000000107a0e995 _PyFunction_FastCallDict + 501
	145 libpython3.7m.dylib                 0x0000000107a0ffb6 _PyObject_Call_Prepend + 150
	146 libpython3.7m.dylib                 0x0000000107a67311 slot_tp_init + 177
	147 libpython3.7m.dylib                 0x0000000107a62804 type_call + 292
	148 libpython3.7m.dylib                 0x0000000107a0ed21 _PyObject_FastCallKeywords + 577
	149 libpython3.7m.dylib                 0x0000000107aeb435 call_function + 789
	150 libpython3.7m.dylib                 0x0000000107ae802e _PyEval_EvalFrameDefault + 29342
	151 libpython3.7m.dylib                 0x0000000107aec1a5 _PyEval_EvalCodeWithName + 2981
	152 libpython3.7m.dylib                 0x0000000107ae0cf0 PyEval_EvalCode + 48
	153 libpython3.7m.dylib                 0x0000000107b258fe PyRun_FileExFlags + 174
	154 libpython3.7m.dylib                 0x0000000107b24df5 PyRun_SimpleFileExFlags + 277
	155 libpython3.7m.dylib                 0x0000000107b4831f pymain_main + 6959
	156 libpython3.7m.dylib                 0x0000000107b48efd _Py_UnixMain + 125
	157 python3.7                           0x000000010777ff24 start + 52
)
libc++abi.dylib: terminating with uncaught exception of type NSException
/nix/store/2kq3igrr75pj6nay6phchgn5x1z1f30z-stdenv-darwin/setup: line 1316: 73656 Abort trap: 6           nosetests GPy/testing/linalg_test.py GPy/testing/model_tests.py
```
