From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] diffoscope: add set -eou pipefail, enable unfree packages in lint-missing-tools
Date: Tue, 04 Jul 2023 18:25:15 +0000
Message-ID: <241538.patch.ddac58c1ad62@nixpkgs.nixlore.dev>
In-Reply-To: <241538@nixpkgs.nixlore.dev>
References: <241538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241538/commits/ddac58c1ad620eee32cca2f06015f9dd4a33bd56
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/diffoscope/list-missing-tools.sh | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/diffoscope/list-missing-tools.sh b/pkgs/tools/misc/diffoscope/list-missing-tools.sh
index 5f4d118cfed7..fd9dbe9750d4 100755
--- a/pkgs/tools/misc/diffoscope/list-missing-tools.sh
+++ b/pkgs/tools/misc/diffoscope/list-missing-tools.sh
@@ -3,7 +3,9 @@
 # This script lists all the optional command-line tools that diffoscope can use
 # (i.e. `diffoscope --list-tools`) but are missing from the Nix expression.
 
-diffoscope=$(nix-build --no-out-link -E 'with import ./. {}; diffoscope.override { enableBloat = true; }')/bin/diffoscope
+set -eou pipefail
+
+diffoscope=$(nix-build --no-out-link -E 'with import ./. {}; diffoscope.override { enableBloat = true; enableUnfree = true; }')/bin/diffoscope
 
 required=$($diffoscope --list-tools | \
     grep '^External-Tools-Required:' | \
