From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mdbook-pagetoc: init at unstable-2022-09-20
Date: Wed, 21 Sep 2022 19:52:53 +0000
Message-ID: <192298.patch.c93870756fd2@nixpkgs.nixlore.dev>
In-Reply-To: <192298@nixpkgs.nixlore.dev>
References: <192298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192298/commits/c93870756fd25054773edfdfafe70d1ae2f087ca
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/tools/text/mdbook-pagetoc/default.nix | 22 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/tools/text/mdbook-pagetoc/default.nix

diff --git a/pkgs/tools/text/mdbook-pagetoc/default.nix b/pkgs/tools/text/mdbook-pagetoc/default.nix
new file mode 100644
index 000000000000..ab4790f47852
--- /dev/null
+++ b/pkgs/tools/text/mdbook-pagetoc/default.nix
@@ -0,0 +1,22 @@
+{ lib, stdenv, fetchFromGitHub, rustPlatform }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "mdbook-pagetoc";
+  version = "unstable-2022-09-20";
+
+  src = fetchFromGitHub {
+    owner = "JorelAli";
+    repo = pname;
+    rev = "dc68cb088062bbcc31d72e7c921d7e81666a8754";
+    sha256 = "sha256-YRkAHLsEBtEB3sxSF/cng9Ftdt4m/EupB9gKcbNoSN8=";
+  };
+
+  cargoSha256 = "sha256-sV/1caeXq/he92cvAajDL7pZJN1XCzf/DDXKnPKU1XQ=";
+
+  meta = with lib; {
+    description = "A page table of contents for mdBook";
+    homepage = "https://github.com/JorelAli/mdbook-pagetoc";
+    license = [ licenses.wtfpl ];
+    maintainers = with maintainers; [ matthiasbeyer ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1cd3ea826e86..eea5b793c49f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8324,6 +8324,8 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) CoreServices;
   };
 
+  mdbook-pagetoc = callPackage ../tools/text/mdbook-pagetoc { };
+
   mdbook-pdf = callPackage ../tools/text/mdbook-pdf {
     inherit (darwin.apple_sdk.frameworks) CoreServices;
   };
