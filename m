From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] wrapper-common: quoteString: init
Date: Wed, 07 Sep 2022 13:00:39 +0000
Message-ID: <190126.patch.968b5a2d37f0@nixpkgs.nixlore.dev>
In-Reply-To: <190126@nixpkgs.nixlore.dev>
References: <190126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190126/commits/968b5a2d37f05ec04e0d1a14e4215ae38a4b698a
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/wrapper-common/utils.bash | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/build-support/wrapper-common/utils.bash b/pkgs/build-support/wrapper-common/utils.bash
index 433af10158cb..dc7140a04d0f 100644
--- a/pkgs/build-support/wrapper-common/utils.bash
+++ b/pkgs/build-support/wrapper-common/utils.bash
@@ -169,3 +169,9 @@ filterRpathFlags() {
 escapeString() {
     printf '%q' "$1"
 }
+
+# quote a string.
+# always add quotes, also when not needed.
+quoteString() {
+    echo "${1@Q}"
+}
