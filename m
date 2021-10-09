From: "Emile" <mail@emile.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mapcidr: init at 0.0.8
Date: Sat, 09 Oct 2021 13:04:41 +0000
Message-ID: <141102.patch.48bf4aa0deec@nixpkgs.nixlore.dev>
In-Reply-To: <141102@nixpkgs.nixlore.dev>
References: <141102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141102/commits/48bf4aa0deecb4842cb2965e162d8e6cc0b773a3
X-GitHub-Login: HanEmile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/mapcidr/default.nix | 34 +++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/tools/misc/mapcidr/default.nix

diff --git a/pkgs/tools/misc/mapcidr/default.nix b/pkgs/tools/misc/mapcidr/default.nix
new file mode 100644
index 000000000000..838a5caa12b9
--- /dev/null
+++ b/pkgs/tools/misc/mapcidr/default.nix
@@ -0,0 +1,34 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+}:
+
+buildGoModule rec {
+    pname = "mapcidr";
+    version = "0.0.8";
+
+    src = fetchFromGitHub {
+        owner = "projectdiscovery";
+        repo = pname;
+        rev = "v${version}";
+        sha256 = "sha256-hlMIgSsSqvMx6Y7JnR7L9muTLWPfxDN5raJRezt99G0=";
+    };
+
+    vendorSha256 = "sha256-zp+XaSZgSMwJK+EEiTaJKBTPiKYaYpTtArnGBmHUGzE=";
+
+    modRoot = ".";
+    subPackages = [
+        "cmd/mapcidr"
+    ];
+
+    meta = with lib; {
+        description = "Small utility program to perform multiple operations for a given subnet/CIDR ranges.";
+        longDescription = ''
+            mapCIDR is developed to ease load distribution for mass scanning
+            operations, it can be used both as a library and as independent CLI tool.
+        '';
+        homepage = "https://github.com/projectdiscovery/mapcidr";
+        license = licenses.mit;
+        maintainers = with maintainers; [ hanemile ];
+    };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 18c5484a9b18..fe8e8db6a1fc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3149,6 +3149,8 @@ with pkgs;
 
   lynis = callPackage ../tools/security/lynis { };
 
+  mapcidr = callPackage ../tools/misc/mapcidr { };
+
   mapproxy = callPackage ../applications/misc/mapproxy { };
 
   marl = callPackage ../development/libraries/marl {};
