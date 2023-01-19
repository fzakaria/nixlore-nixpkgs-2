From: "Tobias Markus" <tobias@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] lprint: init at 1.2.0
Date: Thu, 19 Jan 2023 17:17:53 +0000
Message-ID: <211615.patch.825e26a419b8@nixpkgs.nixlore.dev>
In-Reply-To: <211615@nixpkgs.nixlore.dev>
References: <211615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211615/commits/825e26a419b8c1242b758eb5994fa5ed42bd7243
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/printing/lprint/default.nix | 31 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/applications/printing/lprint/default.nix

diff --git a/pkgs/applications/printing/lprint/default.nix b/pkgs/applications/printing/lprint/default.nix
new file mode 100644
index 000000000000..8664ec068631
--- /dev/null
+++ b/pkgs/applications/printing/lprint/default.nix
@@ -0,0 +1,31 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, pkg-config
+, pappl
+}:
+
+stdenv.mkDerivation rec {
+  pname = "lprint";
+  version = "1.2.0";
+
+  src = fetchFromGitHub {
+    owner = "michaelrsweet";
+    repo = "lprint";
+    rev = "v${version}";
+    hash = "sha256-KgwjYtHbVnAOxzKOevhcohRcsKFsDdYLqrQ2wCc4AVU=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ pappl ];
+
+  meta = with lib; {
+    description = "Label Printer Application";
+    homepage = "https://www.msweet.org/lprint";
+    changelog = "https://github.com/michaelrsweet/lprint/releases/tag/v${version}";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ tmarkus ];
+    platforms = platforms.unix;
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1ebb97cd7bc5..9d772b5de8af 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30184,6 +30184,8 @@ with pkgs;
 
   levant = callPackage ../applications/networking/cluster/levant { };
 
+  lprint = callPackage ../applications/printing/lprint { };
+
   lwm = callPackage ../applications/window-managers/lwm { };
 
   marker = callPackage ../applications/editors/marker { };
