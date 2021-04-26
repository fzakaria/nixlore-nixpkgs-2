From: "busti" <mbust@live.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] octoprint.python.pkgs.octoprint-ldap: init at 1.1.0
Date: Mon, 26 Apr 2021 02:23:10 +0000
Message-ID: <120689.patch.80a440040672@nixpkgs.nixlore.dev>
In-Reply-To: <120689@nixpkgs.nixlore.dev>
References: <120689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120689/commits/80a440040672a5a8a58bba04b3751d2fc024c1f9
X-GitHub-Login: busti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/octoprint/plugins.nix | 21 ++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/applications/misc/octoprint/plugins.nix b/pkgs/applications/misc/octoprint/plugins.nix
index ae2151383bcf..b5aeadffd425 100644
--- a/pkgs/applications/misc/octoprint/plugins.nix
+++ b/pkgs/applications/misc/octoprint/plugins.nix
@@ -206,6 +206,27 @@ in {
     };
   };
 
+  octoprint-ldap = buildPlugin rec {
+    pname = "OctoPrint-LDAP";
+    version = "1.1.0";
+
+    src = fetchFromGitHub {
+      owner = "gillg";
+      repo = pname;
+      rev = "01016c2";
+      sha256 = "0y3v0zpw6pj3gmb7h54402cl2rh0zhv4y31cwfqf1yxhs7bqvzwf";
+    };
+
+    propagatedBuildInputs = with super; [ ldap ];
+
+    meta = with lib; {
+      description = "Octoprint LDAP auth plugin";
+      homepage = "https://github.com/gillg/OctoPrint-LDAP";
+      license = licenses.agpl3;
+      maintainers = with maintainers; [ busti ];
+    };
+  };
+
   printtimegenius = buildPlugin rec {
     pname = "PrintTimeGenius";
     version = "2.2.6";
