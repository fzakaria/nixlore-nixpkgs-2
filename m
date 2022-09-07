From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] wrapper-common: readArrayString: init
Date: Wed, 07 Sep 2022 13:00:40 +0000
Message-ID: <190126.patch.8615fe1855d9@nixpkgs.nixlore.dev>
In-Reply-To: <190126@nixpkgs.nixlore.dev>
References: <190126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190126/commits/8615fe1855d9aeab8ebbec6c811a44fc5b6c5953
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/wrapper-common/utils.bash | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/build-support/wrapper-common/utils.bash b/pkgs/build-support/wrapper-common/utils.bash
index dc7140a04d0f..f92755382163 100644
--- a/pkgs/build-support/wrapper-common/utils.bash
+++ b/pkgs/build-support/wrapper-common/utils.bash
@@ -175,3 +175,10 @@ escapeString() {
 quoteString() {
     echo "${1@Q}"
 }
+
+# read array of strings from a string.
+# decode escapes and quotes, preserve whitespace in strings.
+# compatible with escapeString and quoteString.
+readArrayString() {
+    readarray -d '' "$1" < <(<<<"$2" xargs -r printf '%s\0')
+}
