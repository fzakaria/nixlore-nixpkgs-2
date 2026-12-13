From: "sotormd" <sotormd@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sway-unwrapped: handle LIBINPUT_CONFIG_SCROLL_CIRCULAR
Date: Sun, 13 Dec 2026 07:42:51 +0000
Message-ID: <601729.patch.634ef3af2c3c@nixpkgs.nixlore.dev>
In-Reply-To: <601729@nixpkgs.nixlore.dev>
References: <601729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601729/commits/634ef3af2c3c0ea527e2a849ff8c695f8c732ad1
X-GitHub-Login: sotormd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/sway-unwrapped/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/sw/sway-unwrapped/package.nix b/pkgs/by-name/sw/sway-unwrapped/package.nix
index 44d3cc9ba7b7..c2828dae1751 100644
--- a/pkgs/by-name/sw/sway-unwrapped/package.nix
+++ b/pkgs/by-name/sw/sway-unwrapped/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   replaceVars,
+  fetchpatch2,
   swaybg,
   meson,
   ninja,
@@ -57,6 +58,14 @@ stdenv.mkDerivation (finalAttrs: {
     (replaceVars ./fix-paths.patch {
       inherit swaybg;
     })
+
+    # handle LIBINPUT_CONFIG_SCROLL_CIRCULAR introduced in libinput 1.32.0
+    (fetchpatch2 {
+      name = "handle-libinput-config-scroll-circular.patch";
+      url = "https://github.com/swaywm/sway/commit/1652c54b73f67df17b7b4ab0b0f7048204aa8104.patch?full_index=1";
+      hash = "sha256-BZGG0e9vTwCNe1j5J0QUA7wKfqxSEz3w5OH8PgvIL+k=";
+    })
+
   ]
   ++ lib.optionals (!finalAttrs.isNixOS) [
     # References to /nix/store/... will get GC'ed which causes problems when
