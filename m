From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers/scripts: remove sed script file, normalize name
Date: Fri, 27 Nov 2020 00:32:46 +0000
Message-ID: <105101.patch.67c2129b75c5@nixpkgs.nixlore.dev>
In-Reply-To: <105101@nixpkgs.nixlore.dev>
References: <105101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105101/commits/67c2129b75c5cfc7e4444da928129574025e62e2
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/update-redirected-urls.sh | 12 ++++++++++++
 maintainers/scripts/update_redirected_urls.sh | 11 -----------
 2 files changed, 12 insertions(+), 11 deletions(-)
 create mode 100755 maintainers/scripts/update-redirected-urls.sh
 delete mode 100755 maintainers/scripts/update_redirected_urls.sh

diff --git a/maintainers/scripts/update-redirected-urls.sh b/maintainers/scripts/update-redirected-urls.sh
new file mode 100755
index 000000000000..5ffa9aca5f68
--- /dev/null
+++ b/maintainers/scripts/update-redirected-urls.sh
@@ -0,0 +1,12 @@
+#! /usr/bin/env nix-shell
+#! nix-shell -p bash curl ripgrep jq -i bash
+
+set -euxo pipefail
+
+# Possibly also add non-https redirect, but there were non of those when I first
+# made this script to test that. Feel free to add it when it is relevant.
+curl https://repology.org/api/v1/repository/nix_unstable/problems \
+   | jq -r '.[] | select(.type == "homepage_permanent_https_redirect") | .data | "s@\(.url)@\(.target)@"' \
+   | sort | uniq | tee script.sed
+find -name '*.nix' | xargs -P4 -- sed -f script.sed -i
+rm script.sed
diff --git a/maintainers/scripts/update_redirected_urls.sh b/maintainers/scripts/update_redirected_urls.sh
deleted file mode 100755
index b80275655946..000000000000
--- a/maintainers/scripts/update_redirected_urls.sh
+++ /dev/null
@@ -1,11 +0,0 @@
-#! /usr/bin/env nix-shell
-#! nix-shell -p bash curl ripgrep jq -i bash
-
-set -euxo pipefail
-
-# Possibly also add non-https redirect, but there were non of those when I first
-# made this script to test that. Feel free to add it when it is relevant.
-curl https://repology.org/api/v1/repository/nix_unstable/problems \
-   | jq -r '.[] | select(.type == "homepage_permanent_https_redirect") | .data | "s@\(.url)@\(.target)@"' \
-   | sort | uniq | tee script.sed
-find -name '*.nix' | xargs -P4 -- sed -f script.sed -i
