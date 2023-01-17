From: =?utf-8?q?Benno_F=C3=BCnfst=C3=BCck?= <benno@neodyme.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo/hooks: make vendored deps writeable if dir
Date: Tue, 17 Jan 2023 15:22:57 +0000
Message-ID: <211249.patch.85e64e12deb8@nixpkgs.nixlore.dev>
In-Reply-To: <211249@nixpkgs.nixlore.dev>
References: <211249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211249/commits/85e64e12deb82fa40214824b9e81a3f21004b9ca
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One case where this commonly appears is when using the `cargoLock.lockfile`
argument to `buildRustPackage`.  Without this fix, build scripts failed
when they tried to write to the vendor dir.
---
 pkgs/build-support/rust/hooks/cargo-setup-hook.sh | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/hooks/cargo-setup-hook.sh b/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
index 8146573e79db..1f8718aa2bfb 100644
--- a/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
+++ b/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
@@ -8,7 +8,19 @@ cargoSetupPostUnpackHook() {
     # it writable. If we're using a tarball, the unpackFile hook already handles
     # this for us automatically.
     if [ -z $cargoVendorDir ]; then
-        unpackFile "$cargoDeps"
+        # if the source is a directory (for example, if the vendor dir is built by import-cargo-lock.nix)
+        # then unpackFile just copies the directory, preserving permissions
+        #
+        # if the directory comes from the nix store or contains symlinks into it,
+        # this results in readonly files
+        #
+        # to make it writable, we copy it manually here, resolving symlinks
+        if [ -d "$cargoDeps" ]; then
+          cp -pr -L --reflink=auto -- "$cargoDeps" "$(stripHash "$cargoDeps")"
+          chmod -R a+w "$(stripHash "$cargoDeps")"
+        else
+          unpackFile "$cargoDeps"
+        fi
         export cargoDepsCopy="$(realpath "$(stripHash $cargoDeps)")"
     else
         cargoDepsCopy="$(realpath "$(pwd)/$sourceRoot/${cargoRoot:+$cargoRoot/}${cargoVendorDir}")"
