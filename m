From: "progval" <progval@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mrustc: 0.9 -> 0.10
Date: Fri, 07 Apr 2023 20:53:46 +0000
Message-ID: <224970.c1500636557@nixpkgs.nixlore.dev>
In-Reply-To: <224970@nixpkgs.nixlore.dev>
References: <224970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224970#issuecomment-1500636557
X-GitHub-Login: progval
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks.

> (I'd like to look into this, but I suppose it's not a big deal if it gets rebuilt, since minicargo is very quick to compile and the vast majority of build time is spent on the actual rustc/cargo bootstrap stages.)

I tried this:

```diff
--- a/run_rustc/Makefile	2023-04-07 13:39:06.298958303 +0200
+++ b/run_rustc/Makefile	2023-04-07 13:40:53.476424274 +0200
@@ -152,9 +152,9 @@
 $(LIBDIR_S)libstd.rlib: $(BINDIR_S)rustc $(MINICARGO) Makefile
 	@echo "[MINICARGO] $(RUST_SRC_LIBS)std > $(LIBDIR_S)"
 	mkdir -p $(LIBDIR_S)
-	$V+MRUSTC_PATH=$(abspath $(BINDIR_S)rustc) $(MINICARGO) --vendor-dir $(VENDOR_DIR) --script-overrides ../script-overrides/stable-$(RUSTC_VERSION)-$(PLATFORM)/ --output-dir $(LIBDIR_S) $(RUST_SRC_LIBS)std
-	$V+MRUSTC_PATH=$(abspath $(BINDIR_S)rustc) $(MINICARGO) --vendor-dir $(VENDOR_DIR) --script-overrides ../script-overrides/stable-$(RUSTC_VERSION)-$(PLATFORM)/ --output-dir $(LIBDIR_S) $(RUST_SRC_LIBS)panic_unwind
-	$V+MRUSTC_PATH=$(abspath $(BINDIR_S)rustc) $(MINICARGO) --vendor-dir $(VENDOR_DIR) --script-overrides ../script-overrides/stable-$(RUSTC_VERSION)-$(PLATFORM)/ --output-dir $(LIBDIR_S) $(RUST_SRC_LIBS)test
+	$V+MRUSTC_PATH=$(abspath $(BINDIR_S)rustc) $(MINICARGO) --vendor-dir $(VENDOR_DIR) --script-overrides ../script-overrides/stable-$(RUSTC_VERSION)-$(PLATFORM)/ --manifest-overrides ../rustc-$(RUSTC_VERSION)-overrides.toml --output-dir $(LIBDIR_S) $(RUST_SRC_LIBS)std
+	$V+MRUSTC_PATH=$(abspath $(BINDIR_S)rustc) $(MINICARGO) --vendor-dir $(VENDOR_DIR) --script-overrides ../script-overrides/stable-$(RUSTC_VERSION)-$(PLATFORM)/ --manifest-overrides ../rustc-$(RUSTC_VERSION)-overrides.toml --output-dir $(LIBDIR_S) $(RUST_SRC_LIBS)panic_unwind
+	$V+MRUSTC_PATH=$(abspath $(BINDIR_S)rustc) $(MINICARGO) --vendor-dir $(VENDOR_DIR) --script-overrides ../script-overrides/stable-$(RUSTC_VERSION)-$(PLATFORM)/ --manifest-overrides ../rustc-$(RUSTC_VERSION)-overrides.toml --output-dir $(LIBDIR_S) $(RUST_SRC_LIBS)test
 
 # Build hello_world using the bootstrapping compiler (mrustc-built rustc)
 $(BINDIR_S)hello_world: $(RUST_SRC_HELLO) $(LIBDIR_S)libstd.rlib $(BINDIR_S)rustc

```

which fixes the issue (though I don't understand why it's only a problem when installing).

Now failing differently:

```
(18/19) BUILDING test v0.0.0 with features [std_detect_file_io,std_detect_dlsym_getauxval,panic-unwind]
> /nix/store/54w5f18vb7xy2frx5i091q77l2zaz76x-mrustc-0.10/bin/mrustc ../rustc-1.54.0-src/library/test/src/lib.rs -o output-1.54.0/prefix-s/lib/rustlib/x86_64-unknown-linux-gnu/lib/libtest.rlib --crate-name test --crate-type rlib -C emit-depfile=output-1.54.0/prefix-s/lib/rustlib/x86_64-unknown-linux-gnu/lib/libtest.rlib.d --crate-tag 0_0_0_H640 -g --cfg debug_assertions -O -L output-1.54.0/prefix-s/lib/rustlib/x86_64-unknown-linux-gnu/lib --cfg feature="std_detect_file_io" --cfg feature="std_detect_dlsym_getauxval" --cfg feature="panic-unwind" --edition 2018 --extern cfg_if=output-1.54.0/prefix-s/lib/rustlib/x86_64-unknown-linux-gnu/lib/libcfg_if-0_1_10_H3.rlib --extern getopts=output-1.54.0/prefix-s/lib/rustlib/x86_64-unknown-linux-gnu/lib/libgetopts-0_2_21_H1.rlib --extern term=output-1.54.0/prefix-s/lib/rustlib/x86_64-unknown-linux-gnu/lib/libterm.rlib --extern std=output-1.54.0/prefix-s/lib/rustlib/x86_64-unknown-linux-gnu/lib/libstd.rlib --extern core=output-1.54.0/prefix-s/lib/rustlib/x86_64-unknown-linux-gnu/lib/libcore.rlib --extern libc=output-1.54.0/prefix-s/lib/rustlib/x86_64-unknown-linux-gnu/lib/liblibc-0_2_95_H19.rlib --extern panic_unwind=output-1.54.0/prefix-s/lib/rustlib/x86_64-unknown-linux-gnu/lib/libpanic_unwind.rlib --extern panic_abort=output-1.54.0/prefix-s/lib/rustlib/x86_64-unknown-linux-gnu/lib/libpanic_abort.rlib
output-1.54.0/prefix-s/lib/rustlib/x86_64-unknown-linux-gnu/lib/libtest.rlib.c: In function 'ZRIG2cF10alloc0_0_04sync3Arc1gG4cD8std0_0_0_B4mpsc6stream6Packet1gG2cE14test0_0_0_H6405event13CompletedTest0g3new0g':
output-1.54.0/prefix-s/lib/rustlib/x86_64-unknown-linux-gnu/lib/libtest.rlib.c:69517:127: note: the ABI for passing parameters with 64-byte alignment has changed in GCC 4.6
69517 | static struct s_ZRG2cF10alloc0_0_04sync3Arc1gG4cD8std0_0_0_B4mpsc6stream6Packet1gG2cE14test0_0_0_H6405event13CompletedTest0g  ZRIG2cF10alloc0_0_04sync3Arc1gG4cD8std0_0_0_B4mpsc6stream6Packet1gG2cE14test0_0_0_H6405event13CompletedTest0g3new0g(
      |                                                                                                                               ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
error[E0463]: can't find crate for `std`

make: *** [Makefile:162: output-1.54.0/prefix-s/bin/hello_world] Aborted
```

I think I'll do it your way
