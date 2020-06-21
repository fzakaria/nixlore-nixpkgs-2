From: "chessai" <chessai1996@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] poica: init at 0.2.0
Date: Sun, 21 Jun 2020 04:02:55 +0000
Message-ID: <91211.patch.9e609056031c@nixpkgs.nixlore.dev>
In-Reply-To: <91211@nixpkgs.nixlore.dev>
References: <91211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91211/commits/9e609056031c60c8d59d7f3edbacf87f0f41c776
X-GitHub-Login: chessai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/poica/default.nix | 26 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/libraries/poica/default.nix

diff --git a/pkgs/development/libraries/poica/default.nix b/pkgs/development/libraries/poica/default.nix
new file mode 100644
index 000000000000..8b9b52c9a228
--- /dev/null
+++ b/pkgs/development/libraries/poica/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+  pname = "poica";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "Hirrolot";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "1ghc946g8idygp1ski5ii9b5bgrgrbjfrsk35ngx7gyav794acmi";
+  };
+
+  installPhase = ''
+    mkdir -p $out
+    cp -r include/ $out
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/Hirrolot/poica";
+    description = "ADTs with pattern matching and type introspection for pure C";
+    license = licenses.mit;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ chessai ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e31c42261e72..2cc9c685a83c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6057,6 +6057,8 @@ in
 
   poedit = callPackage ../tools/text/poedit { };
 
+  poica = callPackage ../development/libraries/poica { };
+
   polipo = callPackage ../servers/polipo { };
 
   polkit_gnome = callPackage ../tools/security/polkit-gnome { };
