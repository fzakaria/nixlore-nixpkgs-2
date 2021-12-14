From: "Markus S. Wamser" <github-dev@mail2013.wamser.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [21.05] calibre: fix CVE-2021-44686 (security)
Date: Tue, 14 Dec 2021 20:53:24 +0000
Message-ID: <150760.patch.6b0656668b22@nixpkgs.nixlore.dev>
In-Reply-To: <150760@nixpkgs.nixlore.dev>
References: <150760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150760/commits/6b0656668b22b1e3988e6c6f5909c21f749a40e1
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/calibre/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/applications/misc/calibre/default.nix b/pkgs/applications/misc/calibre/default.nix
index f5c4acb1f997..9d79e343c298 100644
--- a/pkgs/applications/misc/calibre/default.nix
+++ b/pkgs/applications/misc/calibre/default.nix
@@ -1,6 +1,7 @@
 { lib
 , mkDerivation
 , fetchurl
+, fetchpatch
 , poppler_utils
 , pkg-config
 , libpng
@@ -37,6 +38,13 @@ mkDerivation rec {
     ./disable_plugins.patch
     # Automatic version update disabled by default (from Debian)
     ./no_updates_dialog.patch
+
+    # fix for CVE-2021-44686
+    (fetchpatch {
+      name = "0001-CVE-2021-44686.patch";
+      url = "https://github.com/kovidgoyal/calibre/commit/235b7e38c197ba4a3c17531e516610af8795e348.patch";
+      sha256 = "07ncv6r2v05m8rnv4syjfalkpksqpjag6icf1z57nv7k9dkkfmfw";
+    })
   ]
   ++ lib.optional (!unrarSupport) ./dont_build_unrar_plugin.patch;
 
