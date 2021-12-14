From: "David Guibert" <david.guibert@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bootstrap-stage2: set page-size to support 64k pages aarch64 systems.
Date: Tue, 14 Dec 2021 10:35:46 +0000
Message-ID: <150659.patch.1c49f56810b8@nixpkgs.nixlore.dev>
In-Reply-To: <150659@nixpkgs.nixlore.dev>
References: <150659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150659/commits/1c49f56810b891b2964c850357e937bb2f498c57
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/linux/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index b2b0dad82d82..7dd60ba2f0a6 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -272,7 +272,14 @@ in
             mkdir -p "$out"/bin
             cp -a '${prevStage.bintools.bintools}'/bin/* "$out"/bin/
             chmod +w "$out"/bin/ld.bfd
-            patchelf --set-interpreter '${getLibc self}'/lib/ld*.so.? \
+
+            patchelf_options=""
+            # aarch64
+            if test -f $out/lib/ld-linux-aarch64.so.?; then
+               patchelf_options="$patchelf_options --page-size 65536"
+            fi
+
+            patchelf $patchelf_options --set-interpreter '${getLibc self}'/lib/ld*.so.? \
               --set-rpath "${getLibc self}/lib:$(patchelf --print-rpath "$out"/bin/ld.bfd)" \
               "$out"/bin/ld.bfd
           '';
