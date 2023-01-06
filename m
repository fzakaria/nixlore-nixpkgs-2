From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/linux/default.nix: add gcc rebuild during bootstrap
Date: Fri, 06 Jan 2023 04:00:15 +0000
Message-ID: <209063.c1373113133@nixpkgs.nixlore.dev>
In-Reply-To: <209063@nixpkgs.nixlore.dev>
References: <209063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209063#issuecomment-1373113133
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Firefox does not build, but the whole rest of the system does build and (appear to) work with GCC 9.

Firefox build excerpt:
```
/nix/store/va8d5ymiwr61bsx3p9rmdirg5r17gv52-wasm32-unknown-wasi-clang-wrapper-12.0.1/bin/wasm32-unknown-wasi-c++ -Qunused-arguments -std=gnu++17 --sysroot=/nix/store/fpflf31ij31lb05m0hwjzqjh5ypyz3yc-wasi-sysroot -o woff2_common.wasm -c -I/build/firefox-108.0.1/security/rlbox -I/build/firefox-108.0.1/mozobj/security/rlbox -I/build/firefox-108.0.1/third_party/wasm2c/wasm2c -I/build/firefox-108.0.1/extensions/spellcheck/hunspell/glue -I/build/firefox-108.0.1/extensions/spellcheck/hunspell/src -I/build/firefox-108.0.1/gfx/graphite2/src -I/build/firefox-108.0.1/media/libogg -I/build/firefox-108.0.1/parser/expat/lib -I/build/firefox-108.0.1/modules/woff2/include -I/build/firefox-108.0.1/mozobj/dist/include -I/nix/store/x6f22yq0wybxhsq7ginmb054cgqylv4z-nspr-4.35-dev/include -I/nix/store/x6f22yq0wybxhsq7ginmb054cgqylv4z-nspr-4.35-dev/include -I/nix/store/l06kidribbnrwyh8slz7a6ysbf0nhd3s-nss-3.86-dev/include/nss -I/build/firefox-108.0.1/mozobj/dist/include/nss -I/nix/store/bxxq3qnkms0y3q18pd2xxiz1lkymd27v-libpng-apng-1.6.39-dev/include/libpng16 -I/nix/store/wb3zs29jznhqd355jnhp2wh69961jqcx-zlib-1.2.13-dev/include -I/nix/store/3ipg6q8gkyrm3xz3k808rf4gnz32v8sc-pixman-0.42.2/include/pixman-1 -g -Os -fno-exceptions -fno-strict-aliasing -DNDEBUG=1 -DTRIMMED=1 -DMOZILLA_CLIENT -D_WASI_EMULATED_PROCESS_CLOCKS -DMOZ_IN_WASM_SANDBOX '-DPACKAGE_VERSION="moz"' '-DPACKAGE_BUGREPORT="http://bugzilla.mozilla.org/"' -DGRAPHITE2_STATIC -DGRAPHITE2_NFILEFACE -DGRAPHITE2_NTRACING -DGRAPHITE2_NSEGCACHE -DHAVE_EXPAT_CONFIG_H -MD -MP -MF .deps/woff2_common.wasm.pp   /build/firefox-108.0.1/modules/woff2/src/woff2_common.cc
security/rlbox/woff2_dec.wasm
/nix/store/va8d5ymiwr61bsx3p9rmdirg5r17gv52-wasm32-unknown-wasi-clang-wrapper-12.0.1/bin/wasm32-unknown-wasi-c++ -Qunused-arguments -std=gnu++17 --sysroot=/nix/store/fpflf31ij31lb05m0hwjzqjh5ypyz3yc-wasi-sysroot -o woff2_dec.wasm -c -I/build/firefox-108.0.1/security/rlbox -I/build/firefox-108.0.1/mozobj/security/rlbox -I/build/firefox-108.0.1/third_party/wasm2c/wasm2c -I/build/firefox-108.0.1/extensions/spellcheck/hunspell/glue -I/build/firefox-108.0.1/extensions/spellcheck/hunspell/src -I/build/firefox-108.0.1/gfx/graphite2/src -I/build/firefox-108.0.1/media/libogg -I/build/firefox-108.0.1/parser/expat/lib -I/build/firefox-108.0.1/modules/woff2/include -I/build/firefox-108.0.1/mozobj/dist/include -I/nix/store/x6f22yq0wybxhsq7ginmb054cgqylv4z-nspr-4.35-dev/include -I/nix/store/x6f22yq0wybxhsq7ginmb054cgqylv4z-nspr-4.35-dev/include -I/nix/store/l06kidribbnrwyh8slz7a6ysbf0nhd3s-nss-3.86-dev/include/nss -I/build/firefox-108.0.1/mozobj/dist/include/nss -I/nix/store/bxxq3qnkms0y3q18pd2xxiz1lkymd27v-libpng-apng-1.6.39-dev/include/libpng16 -I/nix/store/wb3zs29jznhqd355jnhp2wh69961jqcx-zlib-1.2.13-dev/include -I/nix/store/3ipg6q8gkyrm3xz3k808rf4gnz32v8sc-pixman-0.42.2/include/pixman-1 -g -Os -fno-exceptions -fno-strict-aliasing -DNDEBUG=1 -DTRIMMED=1 -DMOZILLA_CLIENT -D_WASI_EMULATED_PROCESS_CLOCKS -DMOZ_IN_WASM_SANDBOX '-DPACKAGE_VERSION="moz"' '-DPACKAGE_BUGREPORT="http://bugzilla.mozilla.org/"' -DGRAPHITE2_STATIC -DGRAPHITE2_NFILEFACE -DGRAPHITE2_NTRACING -DGRAPHITE2_NSEGCACHE -DHAVE_EXPAT_CONFIG_H -MD -MP -MF .deps/woff2_dec.wasm.pp   /build/firefox-108.0.1/modules/woff2/src/woff2_dec.cc
security/rlbox/woff2_out.wasm
/nix/store/va8d5ymiwr61bsx3p9rmdirg5r17gv52-wasm32-unknown-wasi-clang-wrapper-12.0.1/bin/wasm32-unknown-wasi-c++ -Qunused-arguments -std=gnu++17 --sysroot=/nix/store/fpflf31ij31lb05m0hwjzqjh5ypyz3yc-wasi-sysroot -o woff2_out.wasm -c -I/build/firefox-108.0.1/security/rlbox -I/build/firefox-108.0.1/mozobj/security/rlbox -I/build/firefox-108.0.1/third_party/wasm2c/wasm2c -I/build/firefox-108.0.1/extensions/spellcheck/hunspell/glue -I/build/firefox-108.0.1/extensions/spellcheck/hunspell/src -I/build/firefox-108.0.1/gfx/graphite2/src -I/build/firefox-108.0.1/media/libogg -I/build/firefox-108.0.1/parser/expat/lib -I/build/firefox-108.0.1/modules/woff2/include -I/build/firefox-108.0.1/mozobj/dist/include -I/nix/store/x6f22yq0wybxhsq7ginmb054cgqylv4z-nspr-4.35-dev/include -I/nix/store/x6f22yq0wybxhsq7ginmb054cgqylv4z-nspr-4.35-dev/include -I/nix/store/l06kidribbnrwyh8slz7a6ysbf0nhd3s-nss-3.86-dev/include/nss -I/build/firefox-108.0.1/mozobj/dist/include/nss -I/nix/store/bxxq3qnkms0y3q18pd2xxiz1lkymd27v-libpng-apng-1.6.39-dev/include/libpng16 -I/nix/store/wb3zs29jznhqd355jnhp2wh69961jqcx-zlib-1.2.13-dev/include -I/nix/store/3ipg6q8gkyrm3xz3k808rf4gnz32v8sc-pixman-0.42.2/include/pixman-1 -g -Os -fno-exceptions -fno-strict-aliasing -DNDEBUG=1 -DTRIMMED=1 -DMOZILLA_CLIENT -D_WASI_EMULATED_PROCESS_CLOCKS -DMOZ_IN_WASM_SANDBOX '-DPACKAGE_VERSION="moz"' '-DPACKAGE_BUGREPORT="http://bugzilla.mozilla.org/"' -DGRAPHITE2_STATIC -DGRAPHITE2_NFILEFACE -DGRAPHITE2_NTRACING -DGRAPHITE2_NSEGCACHE -DHAVE_EXPAT_CONFIG_H -MD -MP -MF .deps/woff2_out.wasm.pp   /build/firefox-108.0.1/modules/woff2/src/woff2_out.cc
security/rlbox/rlbox.wasm
rm -f rlbox.wasm
/nix/store/va8d5ymiwr61bsx3p9rmdirg5r17gv52-wasm32-unknown-wasi-clang-wrapper-12.0.1/bin/wasm32-unknown-wasi-c++ -Qunused-arguments -std=gnu++17 --sysroot=/nix/store/fpflf31ij31lb05m0hwjzqjh5ypyz3yc-wasi-sysroot -o rlbox.wasm -Wl,--export-all -Wl,--stack-first -Wl,-z,stack-size=262144 -Wl,--no-entry -Wl,--growable-table ogg_alloc.wasm ogg_bitwise.wasm ogg_framing.wasm xmlparse.wasm xmlrole.wasm xmltok.wasm wasm2c_sandbox_wrapper.wasm mozHunspellRLBoxSandbox.wasm affentry.wasm affixmgr.wasm csutil.wasm hashmgr.wasm hunspell.wasm phonet.wasm replist.wasm suggestmgr.wasm GraphiteExtra.wasm CmapCache.wasm Code.wasm Collider.wasm Decompressor.wasm Face.wasm FeatureMap.wasm FileFace.wasm Font.wasm GlyphCache.wasm GlyphFace.wasm Intervals.wasm Justifier.wasm NameTable.wasm Pass.wasm Position.wasm Segment.wasm Silf.wasm Slot.wasm Sparse.wasm TtfUtil.wasm UtfCodec.wasm call_machine.wasm gr_char_info.wasm gr_face.wasm gr_features.wasm gr_font.wasm gr_logging.wasm gr_segment.wasm gr_slot.wasm json.wasm RLBoxWOFF2Sandbox.wasm table_tags.wasm variable_length.wasm woff2_common.wasm woff2_dec.wasm woff2_out.wasm -lwasi-emulated-process-clocks
wasm-ld: error: unable to find library -lc++abi
wasm-ld: error: unable to find library -lc++
wasm-ld: error: unable to find library -lc++abi
clang-12: error: linker command failed with exit code 1 (use -v to see invocation)
```

Firefox build log:
[ff_fail_log.txt.gz](https://github.com/NixOS/nixpkgs/files/10357214/ff_fail_log.txt.gz)

Now to try with GCC 11, then to do stdenv build time comparisons.
