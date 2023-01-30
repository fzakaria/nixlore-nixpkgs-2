From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/61] talon fix update.sh
Date: Mon, 30 Jan 2023 10:01:46 +0000
Message-ID: <213532.patch.7c8f7aa5abfb@nixpkgs.nixlore.dev>
In-Reply-To: <213532@nixpkgs.nixlore.dev>
References: <213532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213532/commits/7c8f7aa5abfb319cfc2156d543161ac166f9cb9a
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/accessibility/talon/update.sh | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/applications/accessibility/talon/update.sh b/pkgs/applications/accessibility/talon/update.sh
index 53e31a86ce12..e28e68b12e02 100755
--- a/pkgs/applications/accessibility/talon/update.sh
+++ b/pkgs/applications/accessibility/talon/update.sh
@@ -57,9 +57,7 @@ fi
 
 tempfile=$(mktemp --suffix=-$file_archive)
 echo "fetching file from $url to $tempfile ..."
-# TODO restore
-#curl -L $url -o $tempfile
-echo foo >$tempfile # test
+curl -L $url -o $tempfile
 sha256Actual=$(sha256sum $tempfile)
 sha256Actual=${sha256Actual:0:64}
 rm $tempfile
