From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/21] kdeApplications: Include breeze-qt5 theme by default
Date: Thu, 24 Sep 2020 14:31:41 +0000
Message-ID: <98657.patch.4b047b3df420@nixpkgs.nixlore.dev>
In-Reply-To: <98657@nixpkgs.nixlore.dev>
References: <98657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98657/commits/4b047b3df420285374dd8c7292ef29d1089b1800
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/kde/default.nix b/pkgs/applications/kde/default.nix
index 25397773fc00..507576104456 100644
--- a/pkgs/applications/kde/default.nix
+++ b/pkgs/applications/kde/default.nix
@@ -45,6 +45,12 @@ let
 
         outputs = args.outputs or [ "out" ];
 
+        buildInputs =
+          (args.buildInputs or [])
+          # Include the default Plasma theme, in case of a Qt version mismatch
+          # between Plasma and Applications.
+          ++ [libsForQt5.breeze-qt5];
+
         meta = {
           platforms = lib.platforms.linux;
           homepage = "http://www.kde.org";
