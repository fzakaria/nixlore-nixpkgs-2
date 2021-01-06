From: "Karl Hallsby" <karl@hallsby.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/68] octave.pkgs.ga: init at 0.10.2
Date: Wed, 06 Jan 2021 07:56:43 +0000
Message-ID: <108562.patch.0b1f57bb9eb3@nixpkgs.nixlore.dev>
In-Reply-To: <108562@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562/commits/0b1f57bb9eb3fef668d71fb11cf650f1c38d3f25
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/octave-modules/ga/default.nix | 21 +++++++++++++++++++
 pkgs/top-level/octave-packages.nix            |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/octave-modules/ga/default.nix

diff --git a/pkgs/development/octave-modules/ga/default.nix b/pkgs/development/octave-modules/ga/default.nix
new file mode 100644
index 000000000000..a5265a4ce450
--- /dev/null
+++ b/pkgs/development/octave-modules/ga/default.nix
@@ -0,0 +1,21 @@
+{ buildOctavePackage
+, lib
+, fetchurl
+}:
+
+buildOctavePackage rec {
+  pname = "ga";
+  version = "0.10.2";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
+    sha256 = "0s5azn4n174avlmh5gw21zfqfkyxkzn4v09q4l9swv7ldmg3mirv";
+  };
+
+  meta = with lib; {
+    homepage = "https://octave.sourceforge.io/ga/index.html";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ KarlJoad ];
+    description = "Genetic optimization code";
+  };
+}
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index cf187ab9816a..6c7b263789bb 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -97,6 +97,8 @@ makeScope newScope (self:
 
     fuzzy-logic-toolkit = callPackage ../development/octave-modules/fuzzy-logic-toolkit { };
 
+    ga = callPackage ../development/octave-modules/ga { };
+
     general = callPackage ../development/octave-modules/general {
       nettle = pkgs.nettle;
     };
