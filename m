From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wasilibc: add flag for thread support; add extra test case
Date: Wed, 05 Jul 2023 20:48:55 +0000
Message-ID: <241739.c1622480793@nixpkgs.nixlore.dev>
In-Reply-To: <241739@nixpkgs.nixlore.dev>
References: <241739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241739#issuecomment-1622480793
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

firefox-esr now fails with `010bce9: error: unexpected opcode: 0xfc 0xa`
```
/build/firefox-102.12.0/media/ffvpx/config_unix64.h:219:9: warning: 'HAVE_LINUX_PERF_EVENT_H' macro redefined [-Wmacro-redefined]
#define HAVE_LINUX_PERF_EVENT_H 0
        ^
/build/firefox-102.12.0/mozobj/mozilla-config.h:56:9: note: previous definition is here
#define HAVE_LINUX_PERF_EVENT_H 1
        ^
In file included from <built-in>:2:
In file included from /build/firefox-102.12.0/media/ffvpx/libavutil_visibility.h:16:
In file included from /build/firefox-102.12.0/media/ffvpx/libavutil/log.h:25:
In file included from /build/firefox-102.12.0/media/ffvpx/libavutil/avutil.h:296:
In file included from /build/firefox-102.12.0/media/ffvpx/libavutil/common.h:114:
In file included from /build/firefox-102.12.0/media/ffvpx/config.h:52:
In file included from /build/firefox-102.12.0/media/ffvpx/config_common.h:3:
/build/firefox-102.12.0/media/ffvpx/defaults_disabled.h:232:9: warning: 'CONFIG_AV1_PARSER' macro redefined [-Wmacro-redefined]
#define CONFIG_AV1_PARSER 0
        ^
/build/firefox-102.12.0/media/ffvpx/config_unix64.h:681:9: note: previous definition is here
#define CONFIG_AV1_PARSER 1
        ^
In file included from <built-in>:2:
In file included from /build/firefox-102.12.0/media/ffvpx/libavutil_visibility.h:16:
In file included from /build/firefox-102.12.0/media/ffvpx/libavutil/log.h:25:
In file included from /build/firefox-102.12.0/media/ffvpx/libavutil/avutil.h:296:
In file included from /build/firefox-102.12.0/media/ffvpx/libavutil/common.h:114:
In file included from /build/firefox-102.12.0/media/ffvpx/config.h:52:
In file included from /build/firefox-102.12.0/media/ffvpx/config_common.h:3:
/build/firefox-102.12.0/media/ffvpx/defaults_disabled.h:233:9: warning: 'CONFIG_AV1_DECODER' macro redefined [-Wmacro-redefined]
#define CONFIG_AV1_DECODER 0
        ^
/build/firefox-102.12.0/media/ffvpx/config_unix64.h:676:9: note: previous definition is here
#define CONFIG_AV1_DECODER 1
        ^
In file included from <built-in>:2:
In file included from /build/firefox-102.12.0/media/ffvpx/libavutil_visibility.h:16:
In file included from /build/firefox-102.12.0/media/ffvpx/libavutil/log.h:25:
In file included from /build/firefox-102.12.0/media/ffvpx/libavutil/avutil.h:296:
In file included from /build/firefox-102.12.0/media/ffvpx/libavutil/common.h:114:
In file included from /build/firefox-102.12.0/media/ffvpx/config.h:45:
/build/firefox-102.12.0/media/ffvpx/config_unix64.h:219:9: warning: 'HAVE_LINUX_PERF_EVENT_H' macro redefined [-Wmacro-redefined]
#define HAVE_LINUX_PERF_EVENT_H 0
        ^
/build/firefox-102.12.0/mozobj/mozilla-config.h:56:9: note: previous definition is here
#define HAVE_LINUX_PERF_EVENT_H 1
        ^
In file included from <built-in>:2:
In file included from /build/firefox-102.12.0/media/ffvpx/libavutil_visibility.h:16:
In file included from /build/firefox-102.12.0/media/ffvpx/libavutil/log.h:25:
In file included from /build/firefox-102.12.0/media/ffvpx/libavutil/avutil.h:296:
In file included from /build/firefox-102.12.0/media/ffvpx/libavutil/common.h:114:
In file included from /build/firefox-102.12.0/media/ffvpx/config.h:52:
In file included from /build/firefox-102.12.0/media/ffvpx/config_common.h:3:
/build/firefox-102.12.0/media/ffvpx/defaults_disabled.h:232:9: warning: 'CONFIG_AV1_PARSER' macro redefined [-Wmacro-redefined]
#define CONFIG_AV1_PARSER 0
        ^
/build/firefox-102.12.0/media/ffvpx/config_unix64.h:681:9: note: previous definition is here
#define CONFIG_AV1_PARSER 1
        ^
In file included from <built-in>:2:
In file included from /build/firefox-102.12.0/media/ffvpx/libavutil_visibility.h:16:
In file included from /build/firefox-102.12.0/media/ffvpx/libavutil/log.h:25:
In file included from /build/firefox-102.12.0/media/ffvpx/libavutil/avutil.h:296:
In file included from /build/firefox-102.12.0/media/ffvpx/libavutil/common.h:114:
In file included from /build/firefox-102.12.0/media/ffvpx/config.h:52:
In file included from /build/firefox-102.12.0/media/ffvpx/config_common.h:3:
/build/firefox-102.12.0/media/ffvpx/defaults_disabled.h:233:9: warning: 'CONFIG_AV1_DECODER' macro redefined [-Wmacro-redefined]
#define CONFIG_AV1_DECODER 0
        ^
/build/firefox-102.12.0/media/ffvpx/config_unix64.h:676:9: note: previous definition is here
#define CONFIG_AV1_DECODER 1
        ^
3 warnings generated.
3 warnings generated.
3 warnings generated.
In file included from <built-in>:2:
In file included from /build/firefox-102.12.0/media/ffvpx/libavutil_visibility.h:16:
In file included from /build/firefox-102.12.0/media/ffvpx/libavutil/log.h:25:
In file included from /build/firefox-102.12.0/media/ffvpx/libavutil/avutil.h:296:
In file included from /build/firefox-102.12.0/media/ffvpx/libavutil/common.h:114:
In file included from /build/firefox-102.12.0/media/ffvpx/config.h:45:
/build/firefox-102.12.0/media/ffvpx/config_unix64.h:219:9: warning: 'HAVE_LINUX_PERF_EVENT_H' macro redefined [-Wmacro-redefined]
#define HAVE_LINUX_PERF_EVENT_H 0
        ^
/build/firefox-102.12.0/mozobj/mozilla-config.h:56:9: note: previous definition is here
#define HAVE_LINUX_PERF_EVENT_H 1
        ^
In file included from <built-in>:2In file included from <built-in>:2:
In file included from /build/firefox-102.12.0/media/ffvpx/libavutil_visibility.h:16:
In file included from /build/firefox-102.12.0/media/ffvpx/libavutil/log.h:25:
In file included from /build/firefox-102.12.0/media/ffvpx/libavutil/avutil.h:296:
In file included from /build/firefox-102.12.0/media/ffvpx/libavutil/common.h:114:
In file included from /build/firefox-102.12.0/media/ffvpx/config.h:45:
/build/firefox-102.12.0/media/ffvpx/config_unix64.h:219:9: warning: 'HAVE_LINUX_PERF_EVENT_H' macro redefined [-Wmacro-redefined]
#define HAVE_LINUX_PERF_EVENT_H 0
        ^
/build/firefox-102.12.0/mozobj/mozilla-config.h:56:9: note: previous definition is here
#define HAVE_LINUX_PERF_EVENT_H 1
        ^
:
In file included from /build/firefox-102.12.0/media/ffvpx/libavutil_visibility.h:16:
In file included from /build/firefox-102.12.0/media/ffvpx/libavutil/log.h:25:
In file included from /build/firefox-102.12.0/media/ffvpx/libavutil/avutil.h:296:
In file included from /build/firefox-102.12.0/media/ffvpx/libavutil/common.h:114:
In file included from /build/firefox-102.12.0/media/ffvpx/config.hIn file included from <built-in>:2::
In file included from /build/firefox-102.12.0/media/ffvpx/libavutil_visibility.h:16:
In file included from /build/firefox-102.12.0/media/ffvpx/libavutil/log.h:25:
In file included from /build/firefox-102.12.0/media/ffvpx/libavutil/avutil.h:296:
In file included from /build/firefox-102.12.0/media/ffvpx/libavutil/common.h:114:
In file included from /build/firefox-102.12.0/media/ffvpx/config.h:52:
In file included from /build/firefox-102.12.0/media/ffvpx/config_common.h:3:
/build/firefox-102.12.0/media/ffvpx/defaults_disabled.h:232:9: warning: 'CONFIG_AV1_PARSER' macro redefined [-Wmacro-redefined]
#define CONFIG_AV1_PARSER 0
        ^
/build/firefox-102.12.0/media/ffvpx/config_unix64.h:681:9: note: previous definition is here
#define CONFIG_AV1_PARSER 1
        ^
In file included from 52<built-in>:2:
In file included from /build/firefox-102.12.0/media/ffvpx/libavutil_visibility.h:16:
In file included from /build/firefox-102.12.0/media/ffvpx/libavutil/log.h:25:
In file included from /build/firefox-102.12.0/media/ffvpx/libavutil/avutil.h:296:
In file included from /build/firefox-102.12.0/media/ffvpx/libavutil/common.h:114:
In file included from /build/firefox-102.12.0/media/ffvpx/config.h:52:
In file included from /build/firefox-102.12.0/media/ffvpx/config_common.h:3:
/build/firefox-102.12.0/media/ffvpx/defaults_disabled.h:233:9: warning: 'CONFIG_AV1_DECODER' macro redefined [-Wmacro-redefined]
#define CONFIG_AV1_DECODER 0
        ^
/build/firefox-102.12.0/media/ffvpx/config_unix64.h:676:9: note: previous definition is here
#define CONFIG_AV1_DECODER 1
        ^
:
In file included from /build/firefox-102.12.0/media/ffvpx/config_common.h:3:
/build/firefox-102.12.0/media/ffvpx/defaults_disabled.h:232:9: warning: 'CONFIG_AV1_PARSER' macro redefined [-Wmacro-redefined]
#define CONFIG_AV1_PARSER 0
        ^
/build/firefox-102.12.0/media/ffvpx/config_unix64.h:681:9: note: previous definition is here
#define CONFIG_AV1_PARSER 1
        ^
In file included from <built-in>:2:
In file included from /build/firefox-102.12.0/media/ffvpx/libavutil_visibility.h:16:
In file included from /build/firefox-102.12.0/media/ffvpx/libavutil/log.h:25:
In file included from /build/firefox-102.12.0/media/ffvpx/libavutil/avutil.h:296:
In file included from /build/firefox-102.12.0/media/ffvpx/libavutil/common.h:114:
In file included from /build/firefox-102.12.0/media/ffvpx/config.h:52:
In file included from /build/firefox-102.12.0/media/ffvpx/config_common.h:3:
/build/firefox-102.12.0/media/ffvpx/defaults_disabled.h:233:9: warning: 'CONFIG_AV1_DECODER' macro redefined [-Wmacro-redefined]
#define CONFIG_AV1_DECODER 0
        ^
/build/firefox-102.12.0/media/ffvpx/config_unix64.h:676:9: note: previous definition is here
#define CONFIG_AV1_DECODER 1
        ^
3 warnings generated.
3 warnings generated.
3 warnings generated.
3 warnings generated.
make[3]: Leaving directory '/build/firefox-102.12.0/mozobj/media/libdav1d'
make[3]: Leaving directory '/build/firefox-102.12.0/mozobj/media/ffvpx/libavcodec/x86'
3 warnings generated.
3 warnings generated.
3 warnings generated.
3 warnings generated.
make[3]: Leaving directory '/build/firefox-102.12.0/mozobj/toolkit/components/places'
rm -f rlbox.wasm
/nix/store/7k0niyhlmadcs30pcb462diwkdb9kadc-wasm32-unknown-wasi-clang-wrapper-16.0.6/bin/wasm32-unknown-wasi-c++ --sysroot=/nix/store/33cpnqkbwy26jdd88gjx67d828d4j9hi-wasi-sysroot -o rlbox.wasm -Wl,--export-all -Wl,--stack-first -Wl,-z,stack-size=262144 -Wl,--no-entry -Wl,--growable-table ogg_alloc.wasm ogg_bitwise.wasm ogg_framing.wasm xmlparse.wasm xmlrole.wasm xmltok.wasm wasm2c_sandbox_wrapper.wasm mozHunspellRLBoxSandbox.wasm affentry.wasm affixmgr.wasm csutil.wasm hashmgr.wasm hunspell.wasm phonet.wasm replist.wasm suggestmgr.wasm GraphiteExtra.wasm CmapCache.wasm Code.wasm Collider.wasm Decompressor.wasm Face.wasm FeatureMap.wasm FileFace.wasm Font.wasm GlyphCache.wasm GlyphFace.wasm Intervals.wasm Justifier.wasm NameTable.wasm Pass.wasm Position.wasm Segment.wasm Silf.wasm Slot.wasm Sparse.wasm TtfUtil.wasm UtfCodec.wasm call_machine.wasm gr_char_info.wasm gr_face.wasm gr_features.wasm gr_font.wasm gr_logging.wasm gr_segment.wasm gr_slot.wasm json.wasm RLBoxWOFF2Sandbox.wasm table_tags.wasm variable_length.wasm woff2_common.wasm woff2_dec.wasm woff2_out.wasm -lwasi-emulated-process-clocks
../../dist/host/bin/wasm2c -o rlbox.wasm.c rlbox.wasm
3 warnings generated.
010bce9: error: unexpected opcode: 0xfc 0xa
make[3]: *** [/build/firefox-102.12.0/config/rules.mk:510: rlbox.wasm.c] Error 1
make[3]: Leaving directory '/build/firefox-102.12.0/mozobj/security/rlbox'
make[2]: *** [/build/firefox-102.12.0/config/recurse.mk:72: security/rlbox/target-objects] Error 2
make[2]: *** Waiting for unfinished jobs....
3 warnings generated.
3 warnings generated.
make[3]: Leaving directory '/build/firefox-102.12.0/mozobj/tools/profiler'
make[3]: Leaving directory '/build/firefox-102.12.0/mozobj/js/src/gc'
make[3]: Leaving directory '/build/firefox-102.12.0/mozobj/netwerk/dns'
3 warnings generated.
make[3]: Leaving directory '/build/firefox-102.12.0/mozobj/widget'
make[3]: Leaving directory '/build/firefox-102.12.0/mozobj/toolkit/components/url-classifier'
3 warnings generated.
make[3]: Leaving directory '/build/firefox-102.12.0/mozobj/toolkit/components/reputationservice'
3 warnings generated.
3 warnings generated.
make[3]: Leaving directory '/build/firefox-102.12.0/mozobj/security/manager/ssl'
make[3]: Leaving directory '/build/firefox-102.12.0/mozobj/toolkit/components/telemetry'
3 warnings generated.
make[3]: Leaving directory '/build/firefox-102.12.0/mozobj/media/ffvpx/libavcodec'
make[3]: Leaving directory '/build/firefox-102.12.0/mozobj/media/libdav1d/asm'
make[3]: Leaving directory '/build/firefox-102.12.0/mozobj/netwerk/base'
make[3]: Leaving directory '/build/firefox-102.12.0/mozobj/layout/style'
warning: `webrender` (lib) generated 1 warning (run `cargo fix --lib -p webrender` to apply 1 suggestion)
warning: `style` (lib) generated 1 warning
   Compiling gkrust v0.1.0 (/build/firefox-102.12.0/toolkit/library/rust)
    Finished release [optimized] target(s) in 19m 54s
warning: the following packages contain code that will be rejected by a future version of Rust: bindgen v0.56.0 (/build/firefox-102.12.0/third_party/rust/bindgen), cose v0.1.4, nom v5.1.2
note: to see what the problems were, use the option `--future-incompat-report`, or run `cargo report future-incompatibilities --id 1`
make[3]: Leaving directory '/build/firefox-102.12.0/mozobj/toolkit/library/rust'
make[2]: Leaving directory '/build/firefox-102.12.0/mozobj'
make[1]: *** [/build/firefox-102.12.0/config/recurse.mk:34: compile] Error 2
make[1]: Leaving directory '/build/firefox-102.12.0/mozobj'
make: *** [/build/firefox-102.12.0/config/rules.mk:361: default] Error 2
builder for '/nix/store/i2m2akx5zf77cp6zmk2b9y6drks8gxcf-firefox-esr-102-unwrapped-102.12.0esr.drv' failed with exit code 2
```
