From: "pcasaretto" <pcasaretto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Adjust date to resemble the one generate by the official builds
Date: Tue, 13 Sep 2022 19:31:08 +0000
Message-ID: <191106.patch.30947098baf8@nixpkgs.nixlore.dev>
In-Reply-To: <191106@nixpkgs.nixlore.dev>
References: <191106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191106/commits/30947098baf8d7cfcac24ff9c32236ac3b3fd38e
X-GitHub-Login: pcasaretto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/numary/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/numary/default.nix b/pkgs/tools/misc/numary/default.nix
index 4f92df706ef9..87c754306223 100644
--- a/pkgs/tools/misc/numary/default.nix
+++ b/pkgs/tools/misc/numary/default.nix
@@ -8,12 +8,12 @@ buildGoModule rec {
     owner = "numary";
     repo = "ledger";
     rev = "v${version}";
-    hash = "sha256-wMfdCCycVXv6Lg1OVzyNXCDk39OdD9mZvbirPtRQols=";
+    hash = "sha256-ZHiWGKl63Tl0Es9W+ChY9dHsnke8NcoDIOzmlxbzHKI=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
     postFetch = ''
-      date -u -d "@$(git -C $out log -1 --pretty=%ct)" "+%Y-%m-%d %H:%M UTC" > $out/DATE
+      date -u -d "@$(git -C $out log -1 --pretty=%ct)" --iso-8601=seconds > $out/DATE
       git -C $out rev-parse HEAD > $out/COMMIT
       rm -rf $out/.git
     '';
