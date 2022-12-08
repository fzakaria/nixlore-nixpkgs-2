From: "baduhai" <baduhai@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] hunspellDicts: add pt_PT and pt_BR
Date: Thu, 08 Dec 2022 15:14:45 +0000
Message-ID: <205144.patch.4a9bfd97892c@nixpkgs.nixlore.dev>
In-Reply-To: <205144@nixpkgs.nixlore.dev>
References: <205144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205144/commits/4a9bfd97892cb7663f0167d44d17a9af7f4edab9
X-GitHub-Login: baduhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/hunspell/dictionaries.nix       | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/development/libraries/hunspell/dictionaries.nix b/pkgs/development/libraries/hunspell/dictionaries.nix
index 3eee425d4be8..5e040539f80e 100644
--- a/pkgs/development/libraries/hunspell/dictionaries.nix
+++ b/pkgs/development/libraries/hunspell/dictionaries.nix
@@ -878,4 +878,26 @@ rec {
     shortDescription = "Norwegian Nynorsk (Norway)";
     license = with lib.licenses; [ gpl2Only ];
   };
+
+  /* PORTUGUESE */
+
+  pt_PT = pt-pt;
+  pt-pt = mkDictFromLibreOffice {
+    shortName = "pt-pt";
+    dictFileName = "pt_PT";
+    readmeFile = "README_pt_PT.txt";
+    shortDescription = "Portuguese (Portugal)";
+    license = with lib.licenses; [ gpl2 lgpl21 mpl11 ];
+    maintainers = with maintainers; [ baduhai ];
+  };
+
+  pt_BR = pt-br;
+  pt-br = mkDictFromLibreOffice {
+    shortName = "pt-br";
+    dictFileName = "pt_BR";
+    readmeFile = "README_pt_BR.txt";
+    shortDescription = "Brazilian Portuguese (Brazil)";
+    license = with lib.licenses; [ lgpl3 ];
+    maintainers = with maintainers; [ baduhai ];
+  };
 }
