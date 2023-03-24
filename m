From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnustep.make: allow overriding preConfigure in gsmakeDerivation
Date: Fri, 24 Mar 2023 11:48:33 +0000
Message-ID: <222886.patch.4c7c8a68a095@nixpkgs.nixlore.dev>
In-Reply-To: <222886@nixpkgs.nixlore.dev>
References: <222886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222886/commits/4c7c8a68a095940ac71f2c675edc8e4c2f70b680
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnustep/make/builder.sh | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/desktops/gnustep/make/builder.sh b/pkgs/desktops/gnustep/make/builder.sh
index e5c277e796af..736635ab5026 100644
--- a/pkgs/desktops/gnustep/make/builder.sh
+++ b/pkgs/desktops/gnustep/make/builder.sh
@@ -1,7 +1,11 @@
 if [ -e .attrs.sh ]; then source .attrs.sh; fi
 source $stdenv/setup
 
+providedPreConfigure="$preConfigure";
+
 preConfigure() {
+    eval "$providedPreConfigure"
+
     . $GNUSTEP_MAKEFILES/GNUstep.sh
 }
 
