From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nix-update-script: add version regex support
Date: Fri, 25 Nov 2022 10:49:51 +0000
Message-ID: <202828.patch.313fec5cc214@nixpkgs.nixlore.dev>
In-Reply-To: <202828@nixpkgs.nixlore.dev>
References: <202828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202828/commits/313fec5cc21480d2e676c388c3bde9eb54cf507d
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/common-updater/nix-update.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/common-updater/nix-update.nix b/pkgs/common-updater/nix-update.nix
index 13b85bf52fff..ea807130c227 100644
--- a/pkgs/common-updater/nix-update.nix
+++ b/pkgs/common-updater/nix-update.nix
@@ -1,5 +1,12 @@
-{ nix-update }:
+{ lib
+, nix-update
+}:
 
-{ attrPath }:
+{ attrPath
+# Regex to extract version with, i.e. "jq-(.*)"
+, versionRegex ? null
+}:
 
-[ "${nix-update}/bin/nix-update" attrPath ]
+[ "${nix-update}/bin/nix-update" ] ++
+lib.optionals (versionRegex != null) [ "-vr" versionRegex ] ++
+[ attrPath ]
