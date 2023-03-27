From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] newcomputermodern: init at 4.4
Date: Mon, 27 Mar 2023 16:59:57 +0000
Message-ID: <223417.patch.17782d265c18@nixpkgs.nixlore.dev>
In-Reply-To: <223417@nixpkgs.nixlore.dev>
References: <223417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223417/commits/17782d265c18c2e8c2fbb198ef30685def95ee7f
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/newcomputermodern/default.nix | 28 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/data/fonts/newcomputermodern/default.nix

diff --git a/pkgs/data/fonts/newcomputermodern/default.nix b/pkgs/data/fonts/newcomputermodern/default.nix
new file mode 100644
index 000000000000..a1e221599089
--- /dev/null
+++ b/pkgs/data/fonts/newcomputermodern/default.nix
@@ -0,0 +1,28 @@
+{ lib, stdenvNoCC, fetchzip, texlive }:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "newcomputermodern";
+  inherit (src) version;
+
+  src = lib.head (builtins.filter (p: p.tlType == "run") texlive.newcomputermodern.pkgs);
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/fonts/otf
+    mv fonts/opentype/public/newcomputermodern/*.otf $out/share/fonts/otf/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Computer Modern fonts including matching non-latin alphabets";
+    homepage = "https://ctan.org/pkg/newcomputermodern";
+    # "The GUST Font License (GFL), which is a free license, legally
+    # equivalent to the LaTeX Project Public # License (LPPL), version 1.3c or
+    # later." - GUST website
+    license = lib.licenses.lppl13c;
+    maintainers = [ lib.maintainers.drupol ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5fefc525beaa..b3e11ebaacd2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27958,6 +27958,8 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Foundation SystemConfiguration;
   };
 
+  newcomputermodern = callPackage ../data/fonts/newcomputermodern { };
+
   nordic = callPackage ../data/themes/nordic { };
 
   nordzy-cursor-theme = callPackage ../data/icons/nordzy-cursor-theme { };
