From: "hvolkmer" <hvolkmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libedgetpu: package and provide nixos module
Date: Wed, 12 Jun 2024 18:20:54 +0000
Message-ID: <188719.c2163651156@nixpkgs.nixlore.dev>
In-Reply-To: <188719@nixpkgs.nixlore.dev>
References: <188719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188719#issuecomment-2163651156
X-GitHub-Login: hvolkmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried @pdelbarba config and it didn't work for me with NixOS 24.05, frigate 0.13.2, which uses tensorflow 2.13.0, python 3.11. I got a segfault when loading the model file (could repro with a simple python script) when calling  in `/nix/store/10sszc68w7a4yfdzsx1pwzrjx8c0rka8-python3.11-tensorflow-2.13.0/lib/python3.11/site-packages/tensorflow/lite/python/interpreter_wrapper/_pywrap_tensorflow_interpreter_wrapper.so`

This sounds like some conflict between the tensorflow libraries linked in python vs. libedgetpu.

@VTimofeenko docker compile approach worked for me.

Here's the ldd output from the lib compiled with @pdelbarba config:
```
     linux-vdso.so.1 (0x00007ffec8792000)
        libflatbuffers.so.1 => /nix/store/1bysrrykzrjnrd4nl7bwinpcq2vbp8jk-flatbuffers-1.12.1/lib/libflatbuffers.so.1 (0x00007f42faa68000)
        libabsl_flags.so.2308.0.0 => /nix/store/pvxbaxnfi9l9ljmyjbk9lrqc8rcf765p-abseil-cpp-20230802.2/lib/libabsl_flags.so.2308.0.0 (0x00007f42faa63000)
        libabsl_flags_internal.so.2308.0.0 => /nix/store/pvxbaxnfi9l9ljmyjbk9lrqc8rcf765p-abseil-cpp-20230802.2/lib/libabsl_flags_internal.so.2308.0.0 (0x00007f42faa59000)
        libabsl_flags_reflection.so.2308.0.0 => /nix/store/pvxbaxnfi9l9ljmyjbk9lrqc8rcf765p-abseil-cpp-20230802.2/lib/libabsl_flags_reflection.so.2308.0.0 (0x00007f42faa4c000)
        libabsl_flags_marshalling.so.2308.0.0 => /nix/store/pvxbaxnfi9l9ljmyjbk9lrqc8rcf765p-abseil-cpp-20230802.2/lib/libabsl_flags_marshalling.so.2308.0.0 (0x00007f42faa3e000)
        libabsl_hash.so.2308.0.0 => /nix/store/pvxbaxnfi9l9ljmyjbk9lrqc8rcf765p-abseil-cpp-20230802.2/lib/libabsl_hash.so.2308.0.0 (0x00007f42faa39000)
        libabsl_hashtablez_sampler.so.2308.0.0 => /nix/store/pvxbaxnfi9l9ljmyjbk9lrqc8rcf765p-abseil-cpp-20230802.2/lib/libabsl_hashtablez_sampler.so.2308.0.0 (0x00007f42faa33000)
        libabsl_raw_hash_set.so.2308.0.0 => /nix/store/pvxbaxnfi9l9ljmyjbk9lrqc8rcf765p-abseil-cpp-20230802.2/lib/libabsl_raw_hash_set.so.2308.0.0 (0x00007f42faa2d000)
        libabsl_str_format_internal.so.2308.0.0 => /nix/store/pvxbaxnfi9l9ljmyjbk9lrqc8rcf765p-abseil-cpp-20230802.2/lib/libabsl_str_format_internal.so.2308.0.0 (0x00007f42faa10000)
        libusb-1.0.so.0 => /nix/store/s52wvz5i9nlsx0pp1z32bj5ipq5hs45l-libusb-1.0.27/lib/libusb-1.0.so.0 (0x00007f42fa9ee000)
        libstdc++.so.6 => /nix/store/d4dzkmwkyrkc1l8z9x7vcdj193fx4g45-gcc-12.3.0-lib/lib/libstdc++.so.6 (0x00007f42fa7c6000)
        libm.so.6 => /nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52/lib/libm.so.6 (0x00007f42fa6e3000)
        libgcc_s.so.1 => /nix/store/d4dzkmwkyrkc1l8z9x7vcdj193fx4g45-gcc-12.3.0-lib/lib/libgcc_s.so.1 (0x00007f42fa6c2000)
        libc.so.6 => /nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52/lib/libc.so.6 (0x00007f42fa4d5000)
        libabsl_flags_config.so.2308.0.0 => /nix/store/pvxbaxnfi9l9ljmyjbk9lrqc8rcf765p-abseil-cpp-20230802.2/lib/libabsl_flags_config.so.2308.0.0 (0x00007f42fa4cb000)
        libabsl_flags_program_name.so.2308.0.0 => /nix/store/pvxbaxnfi9l9ljmyjbk9lrqc8rcf765p-abseil-cpp-20230802.2/lib/libabsl_flags_program_name.so.2308.0.0 (0x00007f42fa4c5000)
        libabsl_flags_private_handle_accessor.so.2308.0.0 => /nix/store/pvxbaxnfi9l9ljmyjbk9lrqc8rcf765p-abseil-cpp-20230802.2/lib/libabsl_flags_private_handle_accessor.so.2308.0.0 (0x00007f42fa4c0000)
        libabsl_flags_commandlineflag.so.2308.0.0 => /nix/store/pvxbaxnfi9l9ljmyjbk9lrqc8rcf765p-abseil-cpp-20230802.2/lib/libabsl_flags_commandlineflag.so.2308.0.0 (0x00007f42fa4bb000)
        libabsl_flags_commandlineflag_internal.so.2308.0.0 => /nix/store/pvxbaxnfi9l9ljmyjbk9lrqc8rcf765p-abseil-cpp-20230802.2/lib/libabsl_flags_commandlineflag_internal.so.2308.0.0 (0x00007f42fa4b6000)
        libabsl_cord.so.2308.0.0 => /nix/store/pvxbaxnfi9l9ljmyjbk9lrqc8rcf765p-abseil-cpp-20230802.2/lib/libabsl_cord.so.2308.0.0 (0x00007f42fa499000)
        libabsl_cordz_info.so.2308.0.0 => /nix/store/pvxbaxnfi9l9ljmyjbk9lrqc8rcf765p-abseil-cpp-20230802.2/lib/libabsl_cordz_info.so.2308.0.0 (0x00007f42fa492000)
        libabsl_cord_internal.so.2308.0.0 => /nix/store/pvxbaxnfi9l9ljmyjbk9lrqc8rcf765p-abseil-cpp-20230802.2/lib/libabsl_cord_internal.so.2308.0.0 (0x00007f42fa477000)
        libabsl_cordz_functions.so.2308.0.0 => /nix/store/pvxbaxnfi9l9ljmyjbk9lrqc8rcf765p-abseil-cpp-20230802.2/lib/libabsl_cordz_functions.so.2308.0.0 (0x00007f42fa472000)
        libabsl_cordz_handle.so.2308.0.0 => /nix/store/pvxbaxnfi9l9ljmyjbk9lrqc8rcf765p-abseil-cpp-20230802.2/lib/libabsl_cordz_handle.so.2308.0.0 (0x00007f42fa46c000)
        libabsl_crc_cord_state.so.2308.0.0 => /nix/store/pvxbaxnfi9l9ljmyjbk9lrqc8rcf765p-abseil-cpp-20230802.2/lib/libabsl_crc_cord_state.so.2308.0.0 (0x00007f42fa462000)
        libabsl_crc32c.so.2308.0.0 => /nix/store/pvxbaxnfi9l9ljmyjbk9lrqc8rcf765p-abseil-cpp-20230802.2/lib/libabsl_crc32c.so.2308.0.0 (0x00007f42fa45c000)
        libabsl_crc_internal.so.2308.0.0 => /nix/store/pvxbaxnfi9l9ljmyjbk9lrqc8rcf765p-abseil-cpp-20230802.2/lib/libabsl_crc_internal.so.2308.0.0 (0x00007f42fa455000)
        libabsl_crc_cpu_detect.so.2308.0.0 => /nix/store/pvxbaxnfi9l9ljmyjbk9lrqc8rcf765p-abseil-cpp-20230802.2/lib/libabsl_crc_cpu_detect.so.2308.0.0 (0x00007f42fa450000)
        libabsl_bad_optional_access.so.2308.0.0 => /nix/store/pvxbaxnfi9l9ljmyjbk9lrqc8rcf765p-abseil-cpp-20230802.2/lib/libabsl_bad_optional_access.so.2308.0.0 (0x00007f42fa44b000)
        libabsl_city.so.2308.0.0 => /nix/store/pvxbaxnfi9l9ljmyjbk9lrqc8rcf765p-abseil-cpp-20230802.2/lib/libabsl_city.so.2308.0.0 (0x00007f42fa444000)
        libabsl_bad_variant_access.so.2308.0.0 => /nix/store/pvxbaxnfi9l9ljmyjbk9lrqc8rcf765p-abseil-cpp-20230802.2/lib/libabsl_bad_variant_access.so.2308.0.0 (0x00007f42fa43f000)
        libabsl_low_level_hash.so.2308.0.0 => /nix/store/pvxbaxnfi9l9ljmyjbk9lrqc8rcf765p-abseil-cpp-20230802.2/lib/libabsl_low_level_hash.so.2308.0.0 (0x00007f42fa43a000)
        libabsl_exponential_biased.so.2308.0.0 => /nix/store/pvxbaxnfi9l9ljmyjbk9lrqc8rcf765p-abseil-cpp-20230802.2/lib/libabsl_exponential_biased.so.2308.0.0 (0x00007f42fa435000)
        libabsl_synchronization.so.2308.0.0 => /nix/store/pvxbaxnfi9l9ljmyjbk9lrqc8rcf765p-abseil-cpp-20230802.2/lib/libabsl_synchronization.so.2308.0.0 (0x00007f42fa422000)
        libabsl_graphcycles_internal.so.2308.0.0 => /nix/store/pvxbaxnfi9l9ljmyjbk9lrqc8rcf765p-abseil-cpp-20230802.2/lib/libabsl_graphcycles_internal.so.2308.0.0 (0x00007f42fa417000)
        libabsl_kernel_timeout_internal.so.2308.0.0 => /nix/store/pvxbaxnfi9l9ljmyjbk9lrqc8rcf765p-abseil-cpp-20230802.2/lib/libabsl_kernel_timeout_internal.so.2308.0.0 (0x00007f42fa411000)
        libabsl_stacktrace.so.2308.0.0 => /nix/store/pvxbaxnfi9l9ljmyjbk9lrqc8rcf765p-abseil-cpp-20230802.2/lib/libabsl_stacktrace.so.2308.0.0 (0x00007f42fa40c000)
        libabsl_symbolize.so.2308.0.0 => /nix/store/pvxbaxnfi9l9ljmyjbk9lrqc8rcf765p-abseil-cpp-20230802.2/lib/libabsl_symbolize.so.2308.0.0 (0x00007f42fa404000)
        libabsl_malloc_internal.so.2308.0.0 => /nix/store/pvxbaxnfi9l9ljmyjbk9lrqc8rcf765p-abseil-cpp-20230802.2/lib/libabsl_malloc_internal.so.2308.0.0 (0x00007f42fa3fd000)
        libabsl_debugging_internal.so.2308.0.0 => /nix/store/pvxbaxnfi9l9ljmyjbk9lrqc8rcf765p-abseil-cpp-20230802.2/lib/libabsl_debugging_internal.so.2308.0.0 (0x00007f42fa3f4000)
        libabsl_demangle_internal.so.2308.0.0 => /nix/store/pvxbaxnfi9l9ljmyjbk9lrqc8rcf765p-abseil-cpp-20230802.2/lib/libabsl_demangle_internal.so.2308.0.0 (0x00007f42fa3e8000)
        libabsl_time.so.2308.0.0 => /nix/store/pvxbaxnfi9l9ljmyjbk9lrqc8rcf765p-abseil-cpp-20230802.2/lib/libabsl_time.so.2308.0.0 (0x00007f42fa3d1000)
        libabsl_strings.so.2308.0.0 => /nix/store/pvxbaxnfi9l9ljmyjbk9lrqc8rcf765p-abseil-cpp-20230802.2/lib/libabsl_strings.so.2308.0.0 (0x00007f42fa3af000)
        libabsl_string_view.so.2308.0.0 => /nix/store/pvxbaxnfi9l9ljmyjbk9lrqc8rcf765p-abseil-cpp-20230802.2/lib/libabsl_string_view.so.2308.0.0 (0x00007f42fa3aa000)
        libabsl_strings_internal.so.2308.0.0 => /nix/store/pvxbaxnfi9l9ljmyjbk9lrqc8rcf765p-abseil-cpp-20230802.2/lib/libabsl_strings_internal.so.2308.0.0 (0x00007f42fa3a2000)
        libabsl_base.so.2308.0.0 => /nix/store/pvxbaxnfi9l9ljmyjbk9lrqc8rcf765p-abseil-cpp-20230802.2/lib/libabsl_base.so.2308.0.0 (0x00007f42fa39b000)
        libabsl_spinlock_wait.so.2308.0.0 => /nix/store/pvxbaxnfi9l9ljmyjbk9lrqc8rcf765p-abseil-cpp-20230802.2/lib/libabsl_spinlock_wait.so.2308.0.0 (0x00007f42fa396000)
        libabsl_throw_delegate.so.2308.0.0 => /nix/store/pvxbaxnfi9l9ljmyjbk9lrqc8rcf765p-abseil-cpp-20230802.2/lib/libabsl_throw_delegate.so.2308.0.0 (0x00007f42fa38f000)
        libabsl_raw_logging_internal.so.2308.0.0 => /nix/store/pvxbaxnfi9l9ljmyjbk9lrqc8rcf765p-abseil-cpp-20230802.2/lib/libabsl_raw_logging_internal.so.2308.0.0 (0x00007f42fa38a000)
        libabsl_log_severity.so.2308.0.0 => /nix/store/pvxbaxnfi9l9ljmyjbk9lrqc8rcf765p-abseil-cpp-20230802.2/lib/libabsl_log_severity.so.2308.0.0 (0x00007f42fa383000)
        libabsl_int128.so.2308.0.0 => /nix/store/pvxbaxnfi9l9ljmyjbk9lrqc8rcf765p-abseil-cpp-20230802.2/lib/libabsl_int128.so.2308.0.0 (0x00007f42fa37c000)
        libabsl_civil_time.so.2308.0.0 => /nix/store/pvxbaxnfi9l9ljmyjbk9lrqc8rcf765p-abseil-cpp-20230802.2/lib/libabsl_civil_time.so.2308.0.0 (0x00007f42fa374000)
        libabsl_time_zone.so.2308.0.0 => /nix/store/pvxbaxnfi9l9ljmyjbk9lrqc8rcf765p-abseil-cpp-20230802.2/lib/libabsl_time_zone.so.2308.0.0 (0x00007f42fa354000)
        /nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52/lib/ld-linux-x86-64.so.2 => /nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52/lib64/ld-linux-x86-64.so.2 (0x00007f42fabf1000)
        libudev.so.1 => /nix/store/7j8mbhf7c3sigq7lwl5vc5h7lhx34m6d-systemd-minimal-libs-255.6/lib/libudev.so.1 (0x00007f42fa30c000)
        libpthread.so.0 => /nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52/lib/libpthread.so.0 (0x00007f42fa307000)
        librt.so.1 => /nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52/lib/librt.so.1 (0x00007f42fa300000)
        libcap.so.2 => /nix/store/yvhyhcfhc98wm86pw4ygk5jdr804iwrw-libcap-2.69-lib/lib/libcap.so.2 (0x00007f42fa2f2000)
```
Here is the ldd output from @VTimofeenko docker compile approach:

```
   linux-vdso.so.1 (0x00007ffecf147000)
        libusb-1.0.so.0 => not found
        libstdc++.so.6 => not found
        libm.so.6 => /nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52/lib/libm.so.6 (0x00007f301b865000)
        libgcc_s.so.1 => /nix/store/1q9vc0lq7qjlfjz47mfmlzdf86c543jy-xgcc-13.2.0-libgcc/lib/libgcc_s.so.1 (0x00007f301b840000)
        libc.so.6 => /nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52/lib/libc.so.6 (0x00007f301b653000)
        /nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52/lib64/ld-linux-x86-64.so.2 (0x00007f301ba75000)
```

To make this work without "luck" (i.e. having a compatible tensorflow version on both ends), I think the config needs to be changed to compile the library with statically linked dependencies (like in the docker version).
