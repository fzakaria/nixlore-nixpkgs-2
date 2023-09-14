From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-rs: check that system libwebp was linked
Date: Thu, 14 Sep 2023 01:16:29 +0000
Message-ID: <254915.c1718513292@nixpkgs.nixlore.dev>
In-Reply-To: <254915@nixpkgs.nixlore.dev>
References: <254915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254915#issuecomment-1718513292
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, curiously enough, I cross-compiled gst-plugins-rs (x86_64-linux -> aarch64-linux) and it _does_ still link against system libwebpdemux.so, despite what the upstream libwebp-sys2 crate seems like it should be doing based on the `build.rs` 🤔

```
[lily@build01:~/nixpkgs]$ readelf -a /nix/store/23prbi00d4mqy2328mnn2jnmrgnxf0nb-gst-plugins-rs-aarch64-unknown-linux-gnu-0.11.0+fixup/lib/gstreamer-1.0/libgstrswebp.so | grep -i libwebpdemux.so
 0x0000000000000001 (NEEDED)             Shared library: [libwebpdemux.so.2]
```

And indeed the symbols are dynamically loaded (i.e. it's not just unnecessarily marked "needed" for some reason in the ELF header)

```
[lily@build01:~/nixpkgs]$ objdump -T /nix/store/23prbi00d4mqy2328mnn2jnmrgnxf0nb-gst-plugins-rs-aarch64-unknown-linux-gnu-0.11.0+fixup/lib/gstreamer-1.0/libgstrswebp.so | grep -i webp
/nix/store/23prbi00d4mqy2328mnn2jnmrgnxf0nb-gst-plugins-rs-aarch64-unknown-linux-gnu-0.11.0+fixup/lib/gstreamer-1.0/libgstrswebp.so:     file format elf64-little
0000000000000000      DF *UND*  0000000000000000  Base        WebPAnimDecoderDelete
0000000000000000      DF *UND*  0000000000000000  Base        WebPAnimDecoderNewInternal
0000000000000000      DF *UND*  0000000000000000  Base        WebPAnimDecoderGetInfo
0000000000000000      DF *UND*  0000000000000000  Base        WebPAnimDecoderOptionsInitInternal
0000000000000000      DF *UND*  0000000000000000  Base        WebPAnimDecoderHasMoreFrames
0000000000000000      DF *UND*  0000000000000000  Base        WebPAnimDecoderGetNext
00000000000117a0 g    DF .text  000000000000000c  Base        gst_plugin_rswebp_get_desc
0000000000011748 g    DF .text  0000000000000058  Base        gst_plugin_rswebp_register
```
