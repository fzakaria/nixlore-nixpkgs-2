From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox: enable RLBox sandboxing
Date: Wed, 09 Mar 2022 23:47:08 +0000
Message-ID: <163484.c1063492486@nixpkgs.nixlore.dev>
In-Reply-To: <163484@nixpkgs.nixlore.dev>
References: <163484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163484#issuecomment-1063492486
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried `SYSROOT`, `LIBRARY_PATH` `WASM_CXXFLAGS` and now `NIX_CLAGS_LINK`. I cannot get the linker to find those two libraries, which are located below `${wasiSysRoot}/lib`.

```
[...]
security/rlbox/rlbox.wasm
rm -f rlbox.wasm
/nix/store/phf9n58asd4yas9dlmaxvnlbqdbksk48-wasm-clang++ -std=gnu++17 --sysroot=/nix/store/hjbqjl31hv4999acqm1jvvaka089q9kp-wasi-sysroot -o rlbox.wasm -Wl,--export-all -Wl,--stack-first -Wl,-z,stack-size=262144 -Wl,--no-entry -Wl,--growable-table ogg_alloc.wasm ogg_bitwise.wasm ogg_framing.wasm xmlparse.wasm xmlrole.wasm xmltok.wasm wasm2c_sandbox_wrapper.wasm mozHunspellRLBoxSandbox.wasm affentry.wasm affixmgr.wasm csutil.wasm hashmgr.wasm hunspell.wasm phonet.wasm replist.wasm suggestmgr.wasm GraphiteExtra.wasm CmapCache.wasm Code.wasm Collider.wasm Decompressor.wasm Face.wasm FeatureMap.wasm FileFace.wasm Font.wasm GlyphCache.wasm GlyphFace.wasm Intervals.wasm Justifier.wasm NameTable.wasm Pass.wasm Position.wasm Segment.wasm Silf.wasm Slot.wasm Sparse.wasm TtfUtil.wasm UtfCodec.wasm call_machine.wasm gr_char_info.wasm gr_face.wasm gr_features.wasm gr_font.wasm gr_logging.wasm gr_segment.wasm gr_slot.wasm json.wasm RLBoxWOFF2Sandbox.wasm table_tags.wasm variable_length.wasm woff2_common.wasm woff2_dec.wasm woff2_out.wasm -lwasi-emulated-process-clocks
wasm-ld: error: unable to find library -lc++
wasm-ld: error: unable to find library -lc++abi
clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
make[3]: *** [/build/firefox-97.0.2/config/rules.mk:498: rlbox.wasm] Error 1
make[3]: Leaving directory '/build/firefox-97.0.2/obj-x86_64-pc-linux-gnu/security/rlbox'
make[2]: *** [/build/firefox-97.0.2/config/recurse.mk:72: security/rlbox/target-objects] Error 2
make[2]: *** Waiting for unfinished jobs....
```

I do wonder if this is related to this though.

https://github.com/NixOS/nixpkgs/blob/0a32bdca7a47658cb1a4552a8c785b874bbe3417/pkgs/build-support/bintools-wrapper/ld-wrapper.sh#L57-L59

Sorry for everyone trying to help, building firefox is my smallest reproducer. If you have suggestions I will be able to try them out, Firefox builds take ~25-30 minutes for me.
