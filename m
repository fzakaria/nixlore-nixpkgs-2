From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] maintainers/scripts: add update_redirected_urls to fix redirected urls using Repology data
Date: Fri, 02 Oct 2020 08:19:38 +0000
Message-ID: <99369.patch.81013849a7fa@nixpkgs.nixlore.dev>
In-Reply-To: <99369@nixpkgs.nixlore.dev>
References: <99369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99369/commits/81013849a7fad017f726380358d706f4de37d682
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/update_redirected_urls.sh | 11 +++++++++++
 1 file changed, 11 insertions(+)
 create mode 100755 maintainers/scripts/update_redirected_urls.sh

diff --git a/maintainers/scripts/update_redirected_urls.sh b/maintainers/scripts/update_redirected_urls.sh
new file mode 100755
index 000000000000..b80275655946
--- /dev/null
+++ b/maintainers/scripts/update_redirected_urls.sh
@@ -0,0 +1,11 @@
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
