From: "Evils" <evils.devils@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] kicad: update.sh: use created_at date
Date: Fri, 15 Sep 2023 10:49:37 +0000
Message-ID: <255271.patch.e3eb5b9e9d4f@nixpkgs.nixlore.dev>
In-Reply-To: <255271@nixpkgs.nixlore.dev>
References: <255271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255271/commits/e3eb5b9e9d4fd132add48d75c34398131487fb7b
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/electronics/kicad/update.sh | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/science/electronics/kicad/update.sh b/pkgs/applications/science/electronics/kicad/update.sh
index a2804a598388..b47e2d84b336 100755
--- a/pkgs/applications/science/electronics/kicad/update.sh
+++ b/pkgs/applications/science/electronics/kicad/update.sh
@@ -77,7 +77,11 @@ for arg in "$@" "${UPDATE_NIX_PNAME}"; do
 done
 
 here="$( cd "$( dirname "${BASH_SOURCE[0]}" )" >/dev/null 2>&1 && pwd )"
-now=$(date --iso-8601 --utc)
+commit_date() {
+  gitlab_json="$(curl -s https://gitlab.com/api/v4/projects/kicad%2Fcode%2Fkicad/repository/commits/"$1")"
+  commit_created="$(jq .created_at --raw-output <<< "${gitlab_json}")"
+  date --date="${commit_created}" --iso-8601 --utc
+}
 
 file="${here}/versions.nix"
 # just in case this runs in parallel
@@ -138,6 +142,8 @@ for version in "${all_versions[@]}"; do
      || (-n ${check_testing} && ${version} == "testing") \
      || (-n ${check_unstable} && ${version} == "master" ) ]]; then
 
+    now=$(commit_date "${src_version}")
+
     if [[ ${version} == "master" ]]; then
       pname="kicad-unstable"
       new_version="${now}"
