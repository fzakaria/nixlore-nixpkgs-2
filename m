From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] xrootd.fetchxrd: show progress bar with --verbose
Date: Thu, 20 Jul 2023 19:05:54 +0000
Message-ID: <244545.patch.4f3185163894@nixpkgs.nixlore.dev>
In-Reply-To: <244545@nixpkgs.nixlore.dev>
References: <244545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244545/commits/4f318516389444054791920017c5e3e29bfb2c1c
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Show the progress bar and other information during the download.
Provide a way to distinguish connection interrupt from authentication failure.
---
 pkgs/tools/networking/xrootd/fetchxrd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/xrootd/fetchxrd.nix b/pkgs/tools/networking/xrootd/fetchxrd.nix
index c5ec8f02e783..5bad585186ac 100644
--- a/pkgs/tools/networking/xrootd/fetchxrd.nix
+++ b/pkgs/tools/networking/xrootd/fetchxrd.nix
@@ -23,7 +23,7 @@
   }
   ''
     for u in $urls; do
-      xrdcp --force "$u" "$out"
+      xrdcp --verbose --force "$u" "$out"
       ret=$?
       (( ret != 0 )) || break
     done
