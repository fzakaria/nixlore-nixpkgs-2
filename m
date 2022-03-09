From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] discover: Backport cache expiry patch
Date: Wed, 09 Mar 2022 13:44:30 +0000
Message-ID: <163446.patch.167d687b6c16@nixpkgs.nixlore.dev>
In-Reply-To: <163446@nixpkgs.nixlore.dev>
References: <163446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163446/commits/167d687b6c169bedd1bcf6ec470bd572fc32cd4a
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/plasma-5/discover.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/desktops/plasma-5/discover.nix b/pkgs/desktops/plasma-5/discover.nix
index e065837cd2fd..b10fab16f76e 100644
--- a/pkgs/desktops/plasma-5/discover.nix
+++ b/pkgs/desktops/plasma-5/discover.nix
@@ -1,5 +1,6 @@
 { mkDerivation
 , lib
+, fetchpatch
 , extra-cmake-modules
 , gettext
 , kdoctools
@@ -61,4 +62,13 @@ mkDerivation {
     kxmlgui
     plasma-framework
   ];
+  patches = [
+    # The following patch mitigates a cache expiration bug. Upstream requested
+    # we backport this patch to reduce load on KDE infrastructure:
+    # https://mail.kde.org/pipermail/distributions/2022-February/001140.html
+    (fetchpatch {
+      url = "https://invent.kde.org/plasma/discover/-/commit/6257e21c313e21afd80d101d24c78d66621236b1.patch";
+      sha256 = "1sss2wk0qnyk4cv475k1fjkkcd6nskz3hfy5y9nnrxpnw51xai38";
+    })
+  ];
 }
