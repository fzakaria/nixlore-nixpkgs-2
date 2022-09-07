From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] wrapper-common: escapeString: init
Date: Wed, 07 Sep 2022 13:00:38 +0000
Message-ID: <190126.patch.b98af45e98cf@nixpkgs.nixlore.dev>
In-Reply-To: <190126@nixpkgs.nixlore.dev>
References: <190126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190126/commits/b98af45e98cf4f438e903909d923cd21b7a1404e
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/wrapper-common/utils.bash | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/build-support/wrapper-common/utils.bash b/pkgs/build-support/wrapper-common/utils.bash
index 0afccadf3384..433af10158cb 100644
--- a/pkgs/build-support/wrapper-common/utils.bash
+++ b/pkgs/build-support/wrapper-common/utils.bash
@@ -164,3 +164,8 @@ filterRpathFlags() {
     fi
     echo "${ret[@]}"
 }
+
+# backslash-escape a string.
+escapeString() {
+    printf '%q' "$1"
+}
