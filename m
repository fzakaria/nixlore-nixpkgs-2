From: "mornepousse" <mornepousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FreeCAD and KiCad silently fail to decompress .wrz files
Date: Sun, 16 Aug 2026 10:17:17 +0000
Message-ID: <257313.c5306927369@nixpkgs.nixlore.dev>
In-Reply-To: <257313@nixpkgs.nixlore.dev>
References: <257313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257313#issuecomment-5306927369
X-GitHub-Login: mornepousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've examined both aspects of this problem—it turns out they have different causes.

**FreeCAD**. Coin is compiled by default with the ZLIB_RUNTIME_LINKING option enabled, so it calls zlib by its raw name (“zlib1,” “zlib”, “libz”, “libz.so” in src/glue/zlib.cpp). This never resolves under NixOS, causing gzip-compressed VRML to fail. Coin does report this, to stderr, but the GUI hides this message—hence the phrase “silently”:

```
Coin error in zlib glue(): Unable to load zlib DLL/shared object.
Coin warning: File seems to be in gzip format, but zlib support is not available.
```

PR #553049 correctly links zlib and fixes the problem. Flathub encountered the same issue in its
test environment and reached the same conclusion (flathub/org.freecad.FreeCAD#11).

**KiCad.** This already works with version 10.0.5—KiCad does not use coin3d at all;
its VRML plugin links directly to zlib. Verified with `kicad-cli pcb render`, which
runs in command-line mode, on a demo board where every `(model …)` path has been rewritten to point to the same
cube:

```
cube.wrl        25360 bytes  md5 84687bd4…
cube.wrz        25360 bytes  md5 84687bd4…   (byte-identical)
nonexistent.wrl 24365 bytes  md5 c1f57e7f…   (control — differs)
```

The third line is crucial: when a model is missing, the rendering changes, which proves that the
models are indeed loaded and displayed, and that the `.wrz` format produces exactly the same
result as the `.wrl` format.

This issue should therefore be closed once PR #553049 has been merged.
