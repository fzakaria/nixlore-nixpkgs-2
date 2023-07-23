From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ctranslate2: 3.16.1 -> 3.17.1; faster-whisper: 0.6.0 -> 0.7.0
Date: Sun, 23 Jul 2023 11:50:08 +0000
Message-ID: <245014.c1646819781@nixpkgs.nixlore.dev>
In-Reply-To: <245014@nixpkgs.nixlore.dev>
References: <245014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245014#issuecomment-1646819781
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 245014` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages failed to build:

- python311Packages.argos-translate-files
- python311Packages.argos-translate-files.dist
- python311Packages.argostranslate
- python311Packages.argostranslate.dist
- python311Packages.ctranslate2
- python311Packages.ctranslate2.dist
- python311Packages.faster-whisper
- python311Packages.faster-whisper.dist
- python311Packages.libretranslate
- python311Packages.libretranslate.dist
- python311Packages.translatehtml
- python311Packages.translatehtml.dist

  17 packages built:

- ctranslate2
- libretranslate (python310Packages.libretranslate)
- libretranslate.dist (python310Packages.libretranslate.dist)
- python310Packages.argos-translate-files
- python310Packages.argos-translate-files.dist
- python310Packages.argostranslate
- python310Packages.argostranslate.dist
- python310Packages.ctranslate2
- python310Packages.ctranslate2.dist
- python310Packages.faster-whisper
- python310Packages.faster-whisper.dist
- python310Packages.translatehtml
- python310Packages.translatehtml.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist
- wyoming-faster-whisper
- wyoming-faster-whisper.dist

---

All python 3.11 failures trace back to tensorflow and are unrelated to this PR.

<pre>
tensorflow> [6,465 / 7,592] Compiling tensorflow/compiler/mlir/lite/transforms/optimize.cc; 106s local ... (64 actions, 63 running)
tensorflow> ERROR: /build/source/tensorflow/python/util/BUILD:360:11: Compiling tensorflow/python/util/stack_trace.cc failed: (Exit 1): gcc failed: error executing command /nix/store/x7n44lfys59k5ajj9w1fkxw5391cnn5v-gcc-wrapper-12.3.0/bin/gcc -U_FORTIFY_SOURCE -fstack-protector -Wall -Wunused-but-set-parameter -Wno-free-nonheap-object -fno-omit-frame-pointer -g0 -O2 ... (remaining 75 arguments skipped)
tensorflow> In file included from tensorflow/python/util/stack_trace.cc:16:
tensorflow> ./tensorflow/python/util/stack_trace.h: In static member function 'static tensorflow::StackTrace tensorflow::StackTrace::Capture(int)':
tensorflow> ./tensorflow/python/util/stack_trace.h:64:55: error: 'PyThreadState' {aka 'struct _ts'} has no member named 'frame'; did you mean 'cframe'?
tensorflow>    64 |     const PyFrameObject* frame = PyThreadState_GET()->frame;
tensorflow>       |                                                       ^~~~~
tensorflow>       |                                                       cframe
tensorflow> ./tensorflow/python/util/stack_trace.h:66:56: error: invalid use of incomplete type 'const PyFrameObject' {aka 'const struct _frame'}
tensorflow>    66 |     for (; i < limit && frame != nullptr; frame = frame->f_back, ++i) {
tensorflow>       |                                                        ^~
tensorflow> In file included from bazel-out/k8-opt/bin/external/local_config_python/python_include/Python.h:42,
tensorflow>                  from ./tensorflow/python/util/stack_trace.h:19:
tensorflow> bazel-out/k8-opt/bin/external/local_config_python/python_include/pytypedefs.h:22:16: note: forward declaration of 'PyFrameObject' {aka 'struct _frame'}
tensorflow>    22 | typedef struct _frame PyFrameObject;
tensorflow>       |                ^~~~~~
tensorflow> ./tensorflow/python/util/stack_trace.h:67:37: error: invalid use of incomplete type 'const PyFrameObject' {aka 'const struct _frame'}
tensorflow>    67 |       PyCodeObject* code_obj = frame->f_code;
tensorflow>       |                                     ^~
tensorflow> bazel-out/k8-opt/bin/external/local_config_python/python_include/pytypedefs.h:22:16: note: forward declaration of 'PyFrameObject' {aka 'struct _frame'}
tensorflow>    22 | typedef struct _frame PyFrameObject;
tensorflow>       |                ^~~~~~
tensorflow> At global scope:
tensorflow> cc1plus: note: unrecognized command-line option '-Wno-unknown-warning' may have been intended to silence earlier diagnostics
tensorflow> INFO: Elapsed time: 1574.806s, Critical Path: 921.74s
tensorflow> INFO: 6758 processes: 807 internal, 5951 local.
tensorflow> FAILED: Build did NOT complete successfully
</pre>
