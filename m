From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_6_3: build with rust support
Date: Fri, 09 Jun 2023 11:51:25 +0000
Message-ID: <234311.c1584453612@nixpkgs.nixlore.dev>
In-Reply-To: <234311@nixpkgs.nixlore.dev>
References: <234311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234311#issuecomment-1584453612
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changes proposed by this MR to `manual-config.nix` seem to **not enable** a Linux build with a config file that has `CONFIG_RUST=y` set, unfortunately. Even if I pass in a special matching rustc version that definitely works for me when I use a nix shell and `make bzImage` on the Linux repo with Rust support.

As also described in the findings of my approach (<https://github.com/NixOS/nixpkgs/pull/232861>), it is an _incredible pain_ of the Linux build that it silently drops config options and - from the log - it is hard to tell why.

IMHO, We should ensure that we get debugging output of the `scripts/rust_is_available.sh` script. This script is essential to set `CONFIG_RUST_IS_AVAILABLE=y` config. Without this, `CONFIG_RUST=y` is dropped. Without `CONFIG_RUST=y` and `CONFIG_RUST_IS_AVAILABLE=y`, `scripts/target.json` is not generated. The latter is mandatory for out of tree modules.

My testing project: <https://github.com/phip1611/qemu-debugcon-linux-driver/pull/2/commits/5982ad169e59c90983efcba6510b669322a62b54>

## Debugging
Debugging can be assisted with this patch in manual-config.nix:
```diff
diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
index 6d1ad766d68..413abb0f984 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -191,6 +191,7 @@ stdenv.mkDerivation ({
 
     # reads the existing .config file and prompts the user for options in
     # the current kernel source that are not found in the file.
+    make $makeFlags  V=12 "''${makeFlagsArray[@]}" rustavailable || true
     make $makeFlags "''${makeFlagsArray[@]}" oldconfig
     runHook postConfigure
 ```
For the first months of Rust in the Linux kernel, I don't see why it would cause a big problem to keep this additional debug output. I guess it may be helpful to a lot of people that build Linux+Rust in Nix. What do you think?
