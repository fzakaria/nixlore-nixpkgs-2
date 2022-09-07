From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] ld-wrapper: readArrayString NIX_LDFLAGS
Date: Wed, 07 Sep 2022 13:00:43 +0000
Message-ID: <190126.patch.0976cf24ab34@nixpkgs.nixlore.dev>
In-Reply-To: <190126@nixpkgs.nixlore.dev>
References: <190126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190126/commits/0976cf24ab34d3fa892b39803e94d384989e4962
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/bintools-wrapper/ld-wrapper.sh | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/bintools-wrapper/ld-wrapper.sh b/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
index 86a741602201..fc26ed5d0840 100644
--- a/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
+++ b/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
@@ -78,8 +78,13 @@ extraAfter=()
 extraBefore=(${hardeningLDFlags[@]+"${hardeningLDFlags[@]}"})
 
 if [ -z "${NIX_LINK_TYPE_@suffixSalt@:-}" ]; then
-    extraAfter+=($(filterRpathFlags "$linkType" $NIX_LDFLAGS_@suffixSalt@))
-    extraBefore+=($(filterRpathFlags "$linkType" $NIX_LDFLAGS_BEFORE_@suffixSalt@))
+    readArrayString _flags "$NIX_LDFLAGS_@suffixSalt@"
+    filterRpathFlagsArray _flags "$linkType"
+    extraAfter+=("${_flags[@]}")
+
+    readArrayString _flags "$NIX_LDFLAGS_BEFORE_@suffixSalt@"
+    filterRpathFlagsArray _flags "$linkType"
+    extraBefore+=("${_flags[@]}")
 
     # By adding dynamic linker to extraBefore we allow the users set their
     # own dynamic linker as NIX_LD_FLAGS will override earlier set flags
