From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wasilibc: unstable-2022-04-12 -> 16
Date: Fri, 23 Sep 2022 14:29:44 +0000
Message-ID: <192116.c1256290298@nixpkgs.nixlore.dev>
In-Reply-To: <192116@nixpkgs.nixlore.dev>
References: <192116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192116#issuecomment-1256290298
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
firefox-unwrapped> security/rlbox/rlbox.wasm
firefox-unwrapped> rm -f rlbox.wasm
firefox-unwrapped> /nix/store/28r19l0q7biaxk2n2y86swyyb6dl9py6-wasm32-unknown-wasi-clang-wrapper-12.0.1/bin/wasm32-unknown-wasi-c++ -std=gnu++17 --sysroot=/nix/store/grhbx890dp73h0flw6mq2bkpk7jmyvlr-wasi-sysroot -o rlbox.wasm -Wl,--export-all -Wl,--stack-first -Wl,-z,stack-size=262144 -Wl,--no-entry -Wl,--growable-table ogg_alloc.wasm ogg_bitwise.wasm ogg_framing.wasm xmlparse.wasm xmlrole.wasm xmltok.wasm wasm2c_sandbox_wrapper.wasm mozHunspellRLBoxSandbox.wasm affentry.wasm affixmgr.wasm csutil.wasm hashmgr.wasm hunspell.wasm phonet.wasm replist.wasm suggestmgr.wasm GraphiteExtra.wasm CmapCache.wasm Code.wasm Collider.wasm Decompressor.wasm Face.wasm FeatureMap.wasm FileFace.wasm Font.wasm GlyphCache.wasm GlyphFace.wasm Intervals.wasm Justifier.wasm NameTable.wasm Pass.wasm Position.wasm Segment.wasm Silf.wasm Slot.wasm Sparse.wasm TtfUtil.wasm UtfCodec.wasm call_machine.wasm gr_char_info.wasm gr_face.wasm gr_features.wasm gr_font.wasm gr_logging.wasm gr_segment.wasm gr_slot.wasm json.wasm RLBoxWOFF2Sandbox.wasm table_tags.wasm variable_length.wasm woff2_common.wasm woff2_dec.wasm woff2_out.wasm -lwasi-emulated-process-clocks
firefox-unwrapped> ../../dist/host/bin/wasm2c -o rlbox.wasm.c rlbox.wasm
firefox-unwrapped> 00fe7b0: error: unexpected opcode: 0xfc 0xa
firefox-unwrapped> make[3]: *** [/build/firefox-105.0.1/config/rules.mk:510: rlbox.wasm.c] Error 1
firefox-unwrapped> make[3]: Leaving directory '/build/firefox-105.0.1/mozobj/security/rlbox'
firefox-unwrapped> make[2]: *** [/build/firefox-105.0.1/config/recurse.mk:72: security/rlbox/target-objects] Error 2
```

Tested and failed like this on
- 106.0.5
