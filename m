From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] stdenv: support opt-in __structuredAttrs
Date: Mon, 14 Nov 2022 16:32:23 +0000
Message-ID: <175649.c1314036630@nixpkgs.nixlore.dev>
In-Reply-To: <175649@nixpkgs.nixlore.dev>
References: <175649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175649#issuecomment-1314036630
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eh, I guess? It's been too long, I seem to recall there were also differences without the flag enabled, but alas...

I'll start a rebuild :)

With structured-attrs disabled the mesa build worked fine, with it enabled, I got the following log.

So:

> Did you opt in to structuredAttrs to get this build failure?

Yes.

Mesa build with structured-attrs enabled
```
mesa-structured-attrs> structuredAttrs is enabled
mesa-structured-attrs> unpacking sources
mesa-structured-attrs> unpacking source archive /nix/store/ay37x654cba2n6fq7d5fgsima8cyakq7-mesa-22.1.1.tar.xz
mesa-structured-attrs> source root is mesa-22.1.1
mesa-structured-attrs> setting SOURCE_DATE_EPOCH to timestamp 1654117829 of file mesa-22.1.1/subprojects/zlib.wrap
mesa-structured-attrs> patching sources
mesa-structured-attrs> applying patch /nix/store/q6a122idzfix30ffb10jfzl9p3h9793z-musl.patch
mesa-structured-attrs> patching file src/amd/vulkan/winsys/amdgpu/radv_amdgpu_winsys.h
mesa-structured-attrs> patching file src/gallium/drivers/freedreno/freedreno_util.h
mesa-structured-attrs> patching file src/gallium/frontends/nine/nine_debug.c
mesa-structured-attrs> patching file src/util/rand_xor.c
mesa-structured-attrs> applying patch /nix/store/nh9a9sgvxk7ilavcxlp55cxklb3bmb6f-musl-endian.patch
mesa-structured-attrs> patching file src/util/u_endian.h
mesa-structured-attrs> Hunk #1 succeeded at 87 with fuzz 2 (offset 19 lines).
mesa-structured-attrs> applying patch /nix/store/83iibxlzc34xfdg6dqaizngwd9y1wbav-musl-stacksize.patch
mesa-structured-attrs> patching file include/c11/threads_posix.h
mesa-structured-attrs> applying patch /nix/store/3lkxb92zc1dy8h1cw8wcan9ix7543d0h-opencl.patch
mesa-structured-attrs> patching file meson_options.txt
mesa-structured-attrs> patching file src/gallium/targets/opencl/meson.build
mesa-structured-attrs> Hunk #3 succeeded at 113 with fuzz 2 (offset -8 lines).
mesa-structured-attrs> applying patch /nix/store/r6gv9w3a0kcpc93dxywil6pksfcyprpr-disk_cache-include-dri-driver-path-in-cache-key.patch
mesa-structured-attrs> patching file meson_options.txt
mesa-structured-attrs> Hunk #1 succeeded at 366 with fuzz 2 (offset -2 lines).
mesa-structured-attrs> patching file src/util/disk_cache.c
mesa-structured-attrs> Hunk #1 succeeded at 194 (offset -207 lines).
mesa-structured-attrs> Hunk #2 succeeded at 218 (offset -207 lines).
mesa-structured-attrs> patching file src/util/meson.build
mesa-structured-attrs> Hunk #1 succeeded at 254 (offset 75 lines).
mesa-structured-attrs> patching script interpreter paths in .
mesa-structured-attrs> ./src/glx/tests/dispatch-index-check: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/h9b707lggnlbn36qlh2gancggb6prhpb-bash-5.1-p16/bin/bash"
mesa-structured-attrs> ./src/mapi/new/gen_gldispatch_mapi.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/i5z3k2s4qaxs9ca8m30dd8c2fam6x156-python3-3.10.5/bin/python3"
mesa-structured-attrs> ./src/gallium/auxiliary/driver_trace/enums2names.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/i5z3k2s4qaxs9ca8m30dd8c2fam6x156-python3-3.10.5/bin/python3"
mesa-structured-attrs> ./src/gallium/tools/addr2line.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/h9b707lggnlbn36qlh2gancggb6prhpb-bash-5.1-p16/bin/bash"
mesa-structured-attrs> ./src/gallium/tools/trace/format.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/i5z3k2s4qaxs9ca8m30dd8c2fam6x156-python3-3.10.5/bin/python3"
mesa-structured-attrs> ./src/gallium/tools/trace/dump.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/i5z3k2s4qaxs9ca8m30dd8c2fam6x156-python3-3.10.5/bin/python3"
mesa-structured-attrs> ./src/gallium/tools/trace/model.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/i5z3k2s4qaxs9ca8m30dd8c2fam6x156-python3-3.10.5/bin/python3"
mesa-structured-attrs> ./src/gallium/tools/trace/parse.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/i5z3k2s4qaxs9ca8m30dd8c2fam6x156-python3-3.10.5/bin/python3"
mesa-structured-attrs> ./src/gallium/tools/trace/tracediff.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/h9b707lggnlbn36qlh2gancggb6prhpb-bash-5.1-p16/bin/bash"
mesa-structured-attrs> ./src/gallium/tools/trace/dump_state.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/i5z3k2s4qaxs9ca8m30dd8c2fam6x156-python3-3.10.5/bin/python3"
mesa-structured-attrs> ./src/gallium/tools/trace/diff_state.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/i5z3k2s4qaxs9ca8m30dd8c2fam6x156-python3-3.10.5/bin/python3"
mesa-structured-attrs> ./src/gallium/frontends/xa/xa-indent.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/h9b707lggnlbn36qlh2gancggb6prhpb-bash-5.1-p16/bin/sh"
mesa-structured-attrs> ./src/gallium/drivers/radeonsi/ci/radeonsi-run-tests.py: interpreter directive changed from "#!/usr/bin/python3" to "/nix/store/i5z3k2s4qaxs9ca8m30dd8c2fam6x156-python3-3.10.5/bin/python3"
mesa-structured-attrs> ./src/gallium/drivers/freedreno/trace-parser.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/i5z3k2s4qaxs9ca8m30dd8c2fam6x156-python3-3.10.5/bin/python3"
mesa-structured-attrs> ./src/vulkan/overlay-layer/mesa-overlay-control.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/i5z3k2s4qaxs9ca8m30dd8c2fam6x156-python3-3.10.5/bin/python3"
mesa-structured-attrs> ./src/compiler/isaspec/decode.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/i5z3k2s4qaxs9ca8m30dd8c2fam6x156-python3-3.10.5/bin/python3"
mesa-structured-attrs> ./src/compiler/isaspec/encode.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/i5z3k2s4qaxs9ca8m30dd8c2fam6x156-python3-3.10.5/bin/python3"
mesa-structured-attrs> ./src/intel/tools/intel_dump_gpu.in: interpreter directive changed from "#!/bin/bash" to "/nix/store/h9b707lggnlbn36qlh2gancggb6prhpb-bash-5.1-p16/bin/bash"
mesa-structured-attrs> ./src/intel/tools/intel_sanitize_gpu.in: interpreter directive changed from "#!/bin/bash" to "/nix/store/h9b707lggnlbn36qlh2gancggb6prhpb-bash-5.1-p16/bin/bash"
mesa-structured-attrs> ./src/intel/tools/intel_stub_gpu.in: interpreter directive changed from "#!/bin/bash" to "/nix/store/h9b707lggnlbn36qlh2gancggb6prhpb-bash-5.1-p16/bin/bash"
mesa-structured-attrs> ./src/intel/tools/tests/run-test.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/i5z3k2s4qaxs9ca8m30dd8c2fam6x156-python3-3.10.5/bin/python3"
mesa-structured-attrs> ./src/intel/genxml/gen_sort_tags.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/i5z3k2s4qaxs9ca8m30dd8c2fam6x156-python3-3.10.5/bin/python3"
mesa-structured-attrs> ./src/freedreno/computerator/examples/test-opcodes.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/h9b707lggnlbn36qlh2gancggb6prhpb-bash-5.1-p16/bin/bash"
mesa-structured-attrs> ./src/freedreno/computerator/examples/test-flut.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/h9b707lggnlbn36qlh2gancggb6prhpb-bash-5.1-p16/bin/bash"
mesa-structured-attrs> ./bin/commit_in_branch.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/i5z3k2s4qaxs9ca8m30dd8c2fam6x156-python3-3.10.5/bin/python3"
mesa-structured-attrs> ./bin/gen_calendar_entries.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/i5z3k2s4qaxs9ca8m30dd8c2fam6x156-python3-3.10.5/bin/python3"
mesa-structured-attrs> ./bin/gen_release_notes.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/i5z3k2s4qaxs9ca8m30dd8c2fam6x156-python3-3.10.5/bin/python3"
mesa-structured-attrs> ./bin/meson-options.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/i5z3k2s4qaxs9ca8m30dd8c2fam6x156-python3-3.10.5/bin/python3"
mesa-structured-attrs> ./bin/meson-cmd-extract.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/i5z3k2s4qaxs9ca8m30dd8c2fam6x156-python3-3.10.5/bin/python3"
mesa-structured-attrs> ./bin/pick-ui.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/i5z3k2s4qaxs9ca8m30dd8c2fam6x156-python3-3.10.5/bin/python3"
mesa-structured-attrs> ./bin/update-android-headers.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/h9b707lggnlbn36qlh2gancggb6prhpb-bash-5.1-p16/bin/sh"
mesa-structured-attrs> ./bin/post_version.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/i5z3k2s4qaxs9ca8m30dd8c2fam6x156-python3-3.10.5/bin/python3"
mesa-structured-attrs> ./bin/perf-annotate-jit.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/i5z3k2s4qaxs9ca8m30dd8c2fam6x156-python3-3.10.5/bin/python"
mesa-structured-attrs> ./bin/khronos-update.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/i5z3k2s4qaxs9ca8m30dd8c2fam6x156-python3-3.10.5/bin/python3"
mesa-structured-attrs> ./docs/doxygen-wrapper.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/i5z3k2s4qaxs9ca8m30dd8c2fam6x156-python3-3.10.5/bin/python3"
mesa-structured-attrs> ./.gitlab-ci/valve/generate_b2c.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/i5z3k2s4qaxs9ca8m30dd8c2fam6x156-python3-3.10.5/bin/python3"
mesa-structured-attrs> ./.gitlab-ci/bare-metal/telnet-buffer.py: interpreter directive changed from "#!/usr/bin/python3" to "/nix/store/i5z3k2s4qaxs9ca8m30dd8c2fam6x156-python3-3.10.5/bin/python3"
mesa-structured-attrs> ./.gitlab-ci/bare-metal/fastboot_run.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/i5z3k2s4qaxs9ca8m30dd8c2fam6x156-python3-3.10.5/bin/python3"
mesa-structured-attrs> ./.gitlab-ci/bare-metal/poe-on: interpreter directive changed from "#!/bin/bash" to "/nix/store/h9b707lggnlbn36qlh2gancggb6prhpb-bash-5.1-p16/bin/bash"
mesa-structured-attrs> ./.gitlab-ci/bare-metal/google-power-up.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/h9b707lggnlbn36qlh2gancggb6prhpb-bash-5.1-p16/bin/bash"
mesa-structured-attrs> ./.gitlab-ci/bare-metal/poe-off: interpreter directive changed from "#!/bin/bash" to "/nix/store/h9b707lggnlbn36qlh2gancggb6prhpb-bash-5.1-p16/bin/bash"
mesa-structured-attrs> ./.gitlab-ci/bare-metal/cisco-2960-poe-on.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/h9b707lggnlbn36qlh2gancggb6prhpb-bash-5.1-p16/bin/bash"
mesa-structured-attrs> ./.gitlab-ci/bare-metal/arm64_a630_egl.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/h9b707lggnlbn36qlh2gancggb6prhpb-bash-5.1-p16/bin/sh"
mesa-structured-attrs> ./.gitlab-ci/bare-metal/poe-powered.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/h9b707lggnlbn36qlh2gancggb6prhpb-bash-5.1-p16/bin/bash"
mesa-structured-attrs> ./.gitlab-ci/bare-metal/eth008-power-relay.py: interpreter directive changed from "#!/usr/bin/python3" to "/nix/store/i5z3k2s4qaxs9ca8m30dd8c2fam6x156-python3-3.10.5/bin/python3"
mesa-structured-attrs> ./.gitlab-ci/bare-metal/bm-init.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/h9b707lggnlbn36qlh2gancggb6prhpb-bash-5.1-p16/bin/sh"
mesa-structured-attrs> ./.gitlab-ci/bare-metal/poe_run.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/i5z3k2s4qaxs9ca8m30dd8c2fam6x156-python3-3.10.5/bin/python3"
mesa-structured-attrs> ./.gitlab-ci/bare-metal/google-power-relay.py: interpreter directive changed from "#!/usr/bin/python3" to "/nix/store/i5z3k2s4qaxs9ca8m30dd8c2fam6x156-python3-3.10.5/bin/python3"
mesa-structured-attrs> ./.gitlab-ci/bare-metal/google-power-down.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/h9b707lggnlbn36qlh2gancggb6prhpb-bash-5.1-p16/bin/bash"
mesa-structured-attrs> ./.gitlab-ci/bare-metal/expect-output.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/h9b707lggnlbn36qlh2gancggb6prhpb-bash-5.1-p16/bin/bash"
mesa-structured-attrs> ./.gitlab-ci/bare-metal/eth008-power-down.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/h9b707lggnlbn36qlh2gancggb6prhpb-bash-5.1-p16/bin/bash"
mesa-structured-attrs> ./.gitlab-ci/bare-metal/cisco-2960-poe-off.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/h9b707lggnlbn36qlh2gancggb6prhpb-bash-5.1-p16/bin/bash"
mesa-structured-attrs> ./.gitlab-ci/bare-metal/fastboot.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/h9b707lggnlbn36qlh2gancggb6prhpb-bash-5.1-p16/bin/bash"
mesa-structured-attrs> ./.gitlab-ci/bare-metal/cros-servo.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/h9b707lggnlbn36qlh2gancggb6prhpb-bash-5.1-p16/bin/bash"
mesa-structured-attrs> ./.gitlab-ci/bare-metal/serial_buffer.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/i5z3k2s4qaxs9ca8m30dd8c2fam6x156-python3-3.10.5/bin/python3"
mesa-structured-attrs> ./.gitlab-ci/bare-metal/eth008-power-up.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/h9b707lggnlbn36qlh2gancggb6prhpb-bash-5.1-p16/bin/bash"
mesa-structured-attrs> ./.gitlab-ci/deqp-runner.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/h9b707lggnlbn36qlh2gancggb6prhpb-bash-5.1-p16/bin/sh"
mesa-structured-attrs> ./.gitlab-ci/prepare-artifacts.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/h9b707lggnlbn36qlh2gancggb6prhpb-bash-5.1-p16/bin/bash"
mesa-structured-attrs> ./.gitlab-ci/fossilize-runner.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/h9b707lggnlbn36qlh2gancggb6prhpb-bash-5.1-p16/bin/sh"
mesa-structured-attrs> ./.gitlab-ci/gtest-runner.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/h9b707lggnlbn36qlh2gancggb6prhpb-bash-5.1-p16/bin/sh"
mesa-structured-attrs> ./.gitlab-ci/common/intel-gpu-freq.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/h9b707lggnlbn36qlh2gancggb6prhpb-bash-5.1-p16/bin/sh"
mesa-structured-attrs> ./.gitlab-ci/common/generate-env.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/h9b707lggnlbn36qlh2gancggb6prhpb-bash-5.1-p16/bin/bash"
mesa-structured-attrs> ./.gitlab-ci/common/init-stage2.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/h9b707lggnlbn36qlh2gancggb6prhpb-bash-5.1-p16/bin/sh"
mesa-structured-attrs> ./.gitlab-ci/common/start-x.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/h9b707lggnlbn36qlh2gancggb6prhpb-bash-5.1-p16/bin/sh"
mesa-structured-attrs> ./.gitlab-ci/common/init-stage1.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/h9b707lggnlbn36qlh2gancggb6prhpb-bash-5.1-p16/bin/sh"
mesa-structured-attrs> ./.gitlab-ci/common/capture-devcoredump.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/h9b707lggnlbn36qlh2gancggb6prhpb-bash-5.1-p16/bin/sh"
mesa-structured-attrs> ./.gitlab-ci/crosvm-runner.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/h9b707lggnlbn36qlh2gancggb6prhpb-bash-5.1-p16/bin/sh"
mesa-structured-attrs> ./.gitlab-ci/fossils/fossils.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/h9b707lggnlbn36qlh2gancggb6prhpb-bash-5.1-p16/bin/bash"
mesa-structured-attrs> ./.gitlab-ci/crosvm-init.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/h9b707lggnlbn36qlh2gancggb6prhpb-bash-5.1-p16/bin/sh"
mesa-structured-attrs> ./.gitlab-ci/piglit/piglit-traces.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/h9b707lggnlbn36qlh2gancggb6prhpb-bash-5.1-p16/bin/sh"
mesa-structured-attrs> ./.gitlab-ci/piglit/piglit-runner.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/h9b707lggnlbn36qlh2gancggb6prhpb-bash-5.1-p16/bin/sh"
mesa-structured-attrs> ./.gitlab-ci/piglit/run_cl.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/h9b707lggnlbn36qlh2gancggb6prhpb-bash-5.1-p16/bin/bash"
mesa-structured-attrs> ./.gitlab-ci/meson/time.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/h9b707lggnlbn36qlh2gancggb6prhpb-bash-5.1-p16/bin/sh"
mesa-structured-attrs> ./.gitlab-ci/meson/build.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/h9b707lggnlbn36qlh2gancggb6prhpb-bash-5.1-p16/bin/bash"
mesa-structured-attrs> ./.gitlab-ci/meson/time-strace.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/h9b707lggnlbn36qlh2gancggb6prhpb-bash-5.1-p16/bin/sh"
mesa-structured-attrs> ./.gitlab-ci/lava/lava-submit.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/h9b707lggnlbn36qlh2gancggb6prhpb-bash-5.1-p16/bin/bash"
mesa-structured-attrs> ./.gitlab-ci/lava/lava_job_submitter.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/i5z3k2s4qaxs9ca8m30dd8c2fam6x156-python3-3.10.5/bin/python3"
mesa-structured-attrs> ./.gitlab-ci/lava/lava-pytest.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/h9b707lggnlbn36qlh2gancggb6prhpb-bash-5.1-p16/bin/sh"
mesa-structured-attrs> ./.gitlab-ci/container/lava_build.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/h9b707lggnlbn36qlh2gancggb6prhpb-bash-5.1-p16/bin/bash"
mesa-structured-attrs> ./.gitlab-ci/container/create-cross-file.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/h9b707lggnlbn36qlh2gancggb6prhpb-bash-5.1-p16/bin/bash"
mesa-structured-attrs> ./.gitlab-ci/container/container_post_build.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/h9b707lggnlbn36qlh2gancggb6prhpb-bash-5.1-p16/bin/sh"
mesa-structured-attrs> ./.gitlab-ci/container/build-skqp.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/h9b707lggnlbn36qlh2gancggb6prhpb-bash-5.1-p16/bin/bash"
mesa-structured-attrs> ./.gitlab-ci/container/container_pre_build.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/h9b707lggnlbn36qlh2gancggb6prhpb-bash-5.1-p16/bin/sh"
mesa-structured-attrs> ./.gitlab-ci/skqp-runner.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/h9b707lggnlbn36qlh2gancggb6prhpb-bash-5.1-p16/bin/sh"
mesa-structured-attrs> ./.gitlab-ci/vkd3d-proton/run.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/h9b707lggnlbn36qlh2gancggb6prhpb-bash-5.1-p16/bin/sh"
mesa-structured-attrs> configuring
mesa-structured-attrs> meson flags: --buildtype=plain         --libdir=/nix/store/zknkw133zmrbs9797srlyxnhk0h14kqc-mesa-structured-attrs-22.1.1/lib --libexecdir=/nix/store/zknkw133zmrbs9797srlyxnhk0h14kqc-mesa-structured-attrs-22.1.1/libexec         --bindir=/nix/store/zknkw133zmrbs9797srlyxnhk0h14kqc-mesa-structured-attrs-22.1.1/bin --sbindir=/nix/store/zknkw133zmrbs9797srlyxnhk0h14kqc-mesa-structured-attrs-22.1.1/sbin         --includedir=/nix/store/sxbzcv8krdxg2nzvaihgvi7bh1p1dgmw-mesa-structured-attrs-22.1.1-dev/include         --mandir=/nix/store/zknkw133zmrbs9797srlyxnhk0h14kqc-mesa-structured-attrs-22.1.1/share/man --infodir=/nix/store/zknkw133zmrbs9797srlyxnhk0h14kqc-mesa-structured-attrs-22.1.1/share/info         --localedir=/nix/store/zknkw133zmrbs9797srlyxnhk0h14kqc-mesa-structured-attrs-22.1.1/share/locale         -Dauto_features=enabled         -Dwrap_mode=nodownload         --prefix=/nix/store/zknkw133zmrbs9797srlyxnhk0h14kqc-mesa-structured-attrs-22.1.1 --sysconfdir=/etc
mesa-structured-attrs> The Meson build system
mesa-structured-attrs> Version: 0.61.2
mesa-structured-attrs> Source dir: /build/mesa-22.1.1
mesa-structured-attrs> Build dir: /build/mesa-22.1.1/build
mesa-structured-attrs> Build type: native build
mesa-structured-attrs> Program python3 found: YES (/nix/store/i5z3k2s4qaxs9ca8m30dd8c2fam6x156-python3-3.10.5/bin/python3)
mesa-structured-attrs> Project name: mesa
mesa-structured-attrs> Project version: 22.1.1
mesa-structured-attrs> C compiler for the host machine: gcc (gcc 11.3.0 "gcc (GCC) 11.3.0")
mesa-structured-attrs> C linker for the host machine: gcc ld.bfd 2.38
mesa-structured-attrs> C++ compiler for the host machine: g++ (gcc 11.3.0 "g++ (GCC) 11.3.0")
mesa-structured-attrs> C++ linker for the host machine: g++ ld.bfd 2.38
mesa-structured-attrs> Host machine cpu family: x86_64
mesa-structured-attrs> Host machine cpu: x86_64
mesa-structured-attrs> Checking if "-mtls-dialect=gnu2" runs: YES
mesa-structured-attrs> Checking if "split TLSDESC" : links: YES
mesa-structured-attrs> Found pkg-config: /nix/store/yj6j3yh8g4qpa2f2pcajy9gh89w5b2fr-pkg-config-wrapper-0.29.2/bin/pkg-config (0.29.2)
mesa-structured-attrs> Run-time dependency vdpau found: YES 1.5
mesa-structured-attrs> Did not find CMake 'cmake'
mesa-structured-attrs> Found CMake: NO
mesa-structured-attrs> Run-time dependency directx-headers found: NO (tried pkgconfig and cmake)
mesa-structured-attrs> Run-time dependency directx-headers found: NO (tried pkgconfig and cmake)
mesa-structured-attrs> Looking for a fallback subproject for the dependency DirectX-Headers
mesa-structured-attrs> Automatic wrap-based subproject downloading is disabled
mesa-structured-attrs> Subproject  DirectX-Headers is buildable: NO (disabling)
mesa-structured-attrs> Dependency DirectX-Headers from subproject DirectX-Headers found: NO (subproject failed to configure)
mesa-structured-attrs> Run-time dependency xvmc found: YES 1.0.12
mesa-structured-attrs> Run-time dependency xv found: NO (tried pkgconfig and cmake)
mesa-structured-attrs> Run-time dependency libomxil-bellagio found: YES 0.9.3
mesa-structured-attrs> Run-time dependency libtizonia found: NO (tried pkgconfig and cmake)
mesa-structured-attrs> Run-time dependency libtizplatform found: NO (tried pkgconfig and cmake)
mesa-structured-attrs> Run-time dependency tizilheaders found: NO (tried pkgconfig and cmake)
mesa-structured-attrs> Run-time dependency libva found: YES 1.14.0
mesa-structured-attrs> Header <va/va.h> has symbol "VASurfaceAttribDRMFormatModifiers" with dependency libva: YES
mesa-structured-attrs> Run-time dependency libclc found: YES 0.2.0
mesa-structured-attrs> Program python3 found: YES (/nix/store/i5z3k2s4qaxs9ca8m30dd8c2fam6x156-python3-3.10.5/bin/python3)
mesa-structured-attrs> WARNING: Python files installed by Meson might not be found by python interpreter.
mesa-structured-attrs>  This warning can be avoided by setting "python.platlibdir" option.
mesa-structured-attrs> WARNING: Python files installed by Meson might not be found by python interpreter.
mesa-structured-attrs>  This warning can be avoided by setting "python.purelibdir" option.
mesa-structured-attrs> Fetching value of define "ETIME" : 62
mesa-structured-attrs> Checking for function "bswap32" : YES
mesa-structured-attrs> Checking for function "bswap64" : YES
mesa-structured-attrs> Checking for function "clz" : YES
mesa-structured-attrs> Checking for function "clzll" : YES
mesa-structured-attrs> Checking for function "ctz" : YES
mesa-structured-attrs> Checking for function "expect" : YES
mesa-structured-attrs> Checking for function "ffs" : YES
mesa-structured-attrs> Checking for function "ffsll" : YES
mesa-structured-attrs> Checking for function "popcount" : YES
mesa-structured-attrs> Checking for function "popcountll" : YES
mesa-structured-attrs> Checking for function "unreachable" : YES
mesa-structured-attrs> Checking for function "types_compatible_p" : YES
mesa-structured-attrs> Compiler for C supports function attribute const: YES
mesa-structured-attrs> Compiler for C supports function attribute flatten: YES
mesa-structured-attrs> Compiler for C supports function attribute malloc: YES
mesa-structured-attrs> Compiler for C supports function attribute pure: YES
mesa-structured-attrs> Compiler for C supports function attribute unused: YES
mesa-structured-attrs> Compiler for C supports function attribute warn_unused_result: YES
mesa-structured-attrs> Compiler for C supports function attribute weak: YES
mesa-structured-attrs> Compiler for C supports function attribute format: YES
mesa-structured-attrs> Compiler for C supports function attribute packed: YES
mesa-structured-attrs> Compiler for C supports function attribute returns_nonnull: YES
mesa-structured-attrs> Compiler for C supports function attribute alias: YES
mesa-structured-attrs> Compiler for C supports function attribute noreturn: YES
mesa-structured-attrs> Compiler for C supports function attribute visibility:hidden: YES
mesa-structured-attrs> Checking if "__uint128_t" compiles: YES
mesa-structured-attrs> Compiler for C supports link arguments -Wl,--gc-sections: YES
mesa-structured-attrs> Compiler for C supports arguments -Werror=implicit-function-declaration: YES
mesa-structured-attrs> Compiler for C supports arguments -Werror=missing-prototypes: YES
mesa-structured-attrs> Compiler for C supports arguments -Werror=return-type: YES
mesa-structured-attrs> Compiler for C supports arguments -Werror=empty-body: YES
mesa-structured-attrs> Compiler for C supports arguments -Werror=incompatible-pointer-types: YES
mesa-structured-attrs> Compiler for C supports arguments -Werror=int-conversion: YES
mesa-structured-attrs> Compiler for C supports arguments -Wimplicit-fallthrough: YES
mesa-structured-attrs> Compiler for C supports arguments -Wno-missing-field-initializers: YES
mesa-structured-attrs> Compiler for C supports arguments -Wno-format-truncation: YES
mesa-structured-attrs> Compiler for C supports arguments -fno-math-errno: YES
mesa-structured-attrs> Compiler for C supports arguments -fno-trapping-math: YES
mesa-structured-attrs> Compiler for C supports arguments -Qunused-arguments: NO
mesa-structured-attrs> Compiler for C supports arguments -fno-common: YES
mesa-structured-attrs> Compiler for C supports arguments -Wno-microsoft-enum-value: NO
mesa-structured-attrs> Compiler for C supports arguments -Werror=format: YES
mesa-structured-attrs> Compiler for C supports arguments -Wformat-security: YES
mesa-structured-attrs> Compiler for C supports arguments -Werror=thread-safety: NO
mesa-structured-attrs> Compiler for C supports arguments -ffunction-sections: YES
mesa-structured-attrs> Compiler for C supports arguments -fdata-sections: YES
mesa-structured-attrs> Compiler for C++ supports arguments -Werror=return-type: YES
mesa-structured-attrs> Compiler for C++ supports arguments -Werror=empty-body: YES
mesa-structured-attrs> Compiler for C++ supports arguments -Wno-non-virtual-dtor: YES
mesa-structured-attrs> Compiler for C++ supports arguments -Wno-missing-field-initializers: YES
mesa-structured-attrs> Compiler for C++ supports arguments -Wno-format-truncation: YES
mesa-structured-attrs> Compiler for C++ supports arguments -fno-math-errno: YES
mesa-structured-attrs> Compiler for C++ supports arguments -fno-trapping-math: YES
mesa-structured-attrs> Compiler for C++ supports arguments -Qunused-arguments: NO
mesa-structured-attrs> Compiler for C++ supports arguments -flifetime-dse=1: YES
mesa-structured-attrs> Compiler for C++ supports arguments -Wno-microsoft-enum-value: NO
mesa-structured-attrs> Compiler for C++ supports arguments -Werror=format: YES
mesa-structured-attrs> Compiler for C++ supports arguments -Wformat-security: YES
mesa-structured-attrs> Compiler for C++ supports arguments -ffunction-sections: YES
mesa-structured-attrs> Compiler for C++ supports arguments -fdata-sections: YES
mesa-structured-attrs> Compiler for C supports arguments -Wno-override-init: YES
mesa-structured-attrs> Compiler for C supports arguments -Wno-initializer-overrides: NO
mesa-structured-attrs> Compiler for C supports arguments -Werror=pointer-arith: YES
mesa-structured-attrs> Compiler for C supports arguments -Werror=gnu-empty-initializer: NO
mesa-structured-attrs> Compiler for C++ supports arguments -Werror=pointer-arith: YES
mesa-structured-attrs> Compiler for C++ supports arguments -Werror=gnu-empty-initializer: NO
mesa-structured-attrs> Checking if "GCC atomic builtins" compiles: YES
mesa-structured-attrs> Checking if "GCC atomic builtins required -latomic" : links: YES
mesa-structured-attrs> Checking if "GCC 64bit atomics" with dependency : links: YES
mesa-structured-attrs> Library ws2_32 found: NO
mesa-structured-attrs> Header <sys/sysmacros.h> has symbol "major" : YES
mesa-structured-attrs> Header <sys/sysmacros.h> has symbol "minor" : YES
mesa-structured-attrs> Header <sys/sysmacros.h> has symbol "makedev" : YES
mesa-structured-attrs> Header <sys/mkdev.h> has symbol "major" : NO
mesa-structured-attrs> Check usable header "sched.h" : YES
mesa-structured-attrs> Checking for function "sched_getaffinity" : YES
mesa-structured-attrs> Check usable header "xlocale.h" : NO
mesa-structured-attrs> Check usable header "linux/futex.h" : YES
mesa-structured-attrs> Check usable header "endian.h" : YES
mesa-structured-attrs> Check usable header "dlfcn.h" : YES
mesa-structured-attrs> Check usable header "sys/shm.h" : YES
mesa-structured-attrs> Check usable header "cet.h" : YES
mesa-structured-attrs> Check usable header "pthread_np.h" : NO
mesa-structured-attrs> Checking for function "strtof" : YES
mesa-structured-attrs> Checking for function "mkostemp" : YES
mesa-structured-attrs> Checking for function "timespec_get" : YES
mesa-structured-attrs> Checking for function "memfd_create" : YES
mesa-structured-attrs> Checking for function "random_r" : YES
mesa-structured-attrs> Checking for function "flock" : YES
mesa-structured-attrs> Checking for function "strtok_r" : YES
mesa-structured-attrs> Checking for function "getrandom" : YES
mesa-structured-attrs> Checking for function "qsort_r" : YES
mesa-structured-attrs> Checking for function "qsort_s" : NO
mesa-structured-attrs> Header <errno.h> has symbol "program_invocation_name" : YES
mesa-structured-attrs> Checking for function "posix_memalign" : YES
mesa-structured-attrs> Checking whether type "struct dirent" has member "d_type" : YES
mesa-structured-attrs> Checking if "strtod has locale support" : links: YES
mesa-structured-attrs> Checking if "Bsymbolic" : links: YES
mesa-structured-attrs> Checking if "gc-sections" : links: YES
mesa-structured-attrs> Checking if "version-script" : links: YES
mesa-structured-attrs> Checking if "dynamic-list" : links: YES
mesa-structured-attrs> Compiler for C supports link arguments -Wl,--build-id=sha1: YES
mesa-structured-attrs> Checking for function "dlopen" : YES
mesa-structured-attrs> Checking for function "dladdr" with dependency : YES
mesa-structured-attrs> Checking for function "dl_iterate_phdr" : YES
mesa-structured-attrs> Checking for function "clock_gettime" : YES
mesa-structured-attrs> Run-time dependency zlib found: YES 1.2.12
mesa-structured-attrs> Run-time dependency libzstd found: NO (tried pkgconfig and cmake)
mesa-structured-attrs> Run-time dependency threads found: YES
mesa-structured-attrs> Checking for function "pthread_setaffinity_np" with dependency threads: YES
mesa-structured-attrs> Run-time dependency expat found: YES 2.4.8
mesa-structured-attrs> Library m found: YES
mesa-structured-attrs> Message: libdrm 2.4.110 needed because amdgpu has the highest requirement
mesa-structured-attrs> Run-time dependency libdrm_intel found: YES 2.4.111
mesa-structured-attrs> Run-time dependency libdrm_amdgpu found: YES 2.4.111
mesa-structured-attrs> Run-time dependency libdrm_radeon found: YES 2.4.111
mesa-structured-attrs> Run-time dependency libdrm_nouveau found: YES 2.4.111
mesa-structured-attrs> Run-time dependency libdrm found: YES 2.4.111
mesa-structured-attrs> Run-time dependency libudev found: NO (tried pkgconfig and cmake)
mesa-structured-attrs> WARNING: Ignoring LLVM CMake dependency because dynamic was requested
mesa-structured-attrs> llvm-config found: YES (/nix/store/64vwb48lics3nn8vchbab8gxvcm5vzs0-llvm-13.0.1-dev/bin/llvm-config) 13.0.1
mesa-structured-attrs> Run-time dependency LLVM (modules: amdgpu, asmparser, bitreader, bitwriter, core, coverage, engine, executionengine, instcombine, ipo, irreader, libdriver, linker, lto, mcdisassembler, mcjit, native, option, scalaropts, target, transformutils, coroutines) found: YES 13.0.1
mesa-structured-attrs> Run-time dependency spirv-tools found: NO (tried pkgconfig)
mesa-structured-attrs> meson.build:1794:2: ERROR: Dependency "SPIRV-Tools" not found, tried pkgconfig
mesa-structured-attrs> A full log can be found at /build/mesa-22.1.1/build/meson-logs/meson-log.txt
```
