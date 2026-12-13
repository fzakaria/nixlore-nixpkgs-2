From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] losslesscut: update.sh: define UPDATE_NIX_* for manual invocation
Date: Sun, 13 Dec 2026 23:28:48 +0000
Message-ID: <602117.patch.4acd0693193c@nixpkgs.nixlore.dev>
In-Reply-To: <602117@nixpkgs.nixlore.dev>
References: <602117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602117/commits/4acd0693193c09a7a40c4cd13a8da5f5d420e025
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/losslesscut/update.sh | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/lo/losslesscut/update.sh b/pkgs/by-name/lo/losslesscut/update.sh
index e942e17aff15..2ed3cb5e72c2 100755
--- a/pkgs/by-name/lo/losslesscut/update.sh
+++ b/pkgs/by-name/lo/losslesscut/update.sh
@@ -5,6 +5,19 @@ set -eou pipefail
 
 ROOT="$(dirname "$(readlink -f "$0")")"
 
+# Define the UPDATE_NIX_* environment variables
+# in case of manual invocation:
+
+if [[ -z "${UPDATE_NIX_ATTR_PATH-}" ]]; then
+  UPDATE_NIX_ATTR_PATH=losslesscut
+  export UPDATE_NIX_ATTR_PATH
+fi
+
+if [[ -z "${UPDATE_NIX_OLD_VERSION-}" ]]; then
+  UPDATE_NIX_OLD_VERSION=$(nix-instantiate --eval --raw -A "$UPDATE_NIX_ATTR_PATH.version")
+  export UPDATE_NIX_OLD_VERSION
+fi
+
 latestVersion=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} -sL https://api.github.com/repos/mifi/lossless-cut/releases/latest | jq -r '.name')
 
 if [[ "$UPDATE_NIX_OLD_VERSION" == "$latestVersion" ]]; then
