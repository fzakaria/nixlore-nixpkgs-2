From: "Evils" <evils.devils@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] kicad.updateScript: account for the bad 6.9.9 tag
Date: Sat, 25 Dec 2021 22:24:48 +0000
Message-ID: <152149.patch.b7f9203059f3@nixpkgs.nixlore.dev>
In-Reply-To: <152149@nixpkgs.nixlore.dev>
References: <152149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152149/commits/b7f9203059f3a26d7dd8918cb59d48f748bc479b
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/electronics/kicad/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/electronics/kicad/update.sh b/pkgs/applications/science/electronics/kicad/update.sh
index 099440956ae7..defddc036f40 100755
--- a/pkgs/applications/science/electronics/kicad/update.sh
+++ b/pkgs/applications/science/electronics/kicad/update.sh
@@ -28,7 +28,7 @@ export TMPDIR=/tmp
 latest_tag="$(git ls-remote --tags --sort -version:refname \
   https://gitlab.com/kicad/code/kicad.git \
   | grep -o 'refs/tags/[0-9]*\.[0-9]*\.[0-9]*$' \
-  | grep -v ".99" | head -n 1 | cut -d '/' -f 3)"
+  | grep -v "\.99" | grep -v "\.9\.9" | head -n 1 | cut -d '/' -f 3)"
 
 all_versions=( "${latest_tag}" master )
 
