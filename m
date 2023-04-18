From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] didder: init at 1.2.0
Date: Tue, 18 Apr 2023 22:15:28 +0000
Message-ID: <226940.patch.8eec5afb8cc3@nixpkgs.nixlore.dev>
In-Reply-To: <226940@nixpkgs.nixlore.dev>
References: <226940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226940/commits/8eec5afb8cc31f23ee6134d5db8eca9dae39415f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/didder/default.nix | 33 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/tools/graphics/didder/default.nix

diff --git a/pkgs/tools/graphics/didder/default.nix b/pkgs/tools/graphics/didder/default.nix
new file mode 100644
index 000000000000..e5acb60586e0
--- /dev/null
+++ b/pkgs/tools/graphics/didder/default.nix
@@ -0,0 +1,33 @@
+{ lib, stdenv, buildGoModule, fetchFromGitHub, pandoc }:
+
+buildGoModule rec {
+  pname = "didder";
+  version = "1.2.0";
+
+  src = fetchFromGitHub {
+    owner = "makew0rld";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-S1j2TdV0XCrSc7Ua+SdY3JJoWgnFuAMGhUinTKO2Xh4=";
+  };
+
+  vendorHash = "sha256-TEp1YrQquqdEMVvZaNsEB1H/DZsTYmRL257RjQF2JqM=";
+
+  nativeBuildInputs = [ pandoc ];
+
+  postBuild = ''
+    make man
+  '';
+
+  postInstall = ''
+    mkdir -p $out/share/man/man1
+    gzip -c didder.1 > $out/share/man/man1/didder.1.gz
+  '';
+
+  meta = src.meta // {
+    description =
+      "An extensive, fast, and accurate command-line image dithering tool";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ ehmry ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 041a4ab2a9aa..667702d9ddcb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4474,6 +4474,8 @@ with pkgs;
 
   dibbler = callPackage ../tools/networking/dibbler { };
 
+  didder = callPackage ../tools/graphics/didder { };
+
   dieharder = callPackage ../tools/security/dieharder { };
 
   diesel-cli = callPackage ../development/tools/diesel-cli {
