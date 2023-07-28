From: =?utf-8?q?Christina_S=C3=B8rensen?= <christina@cafkafk.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] init: zetta at unstable-2023-06-16
Date: Fri, 28 Jul 2023 08:34:27 +0000
Message-ID: <245843.patch.5ffd5a2353bd@nixpkgs.nixlore.dev>
In-Reply-To: <245843@nixpkgs.nixlore.dev>
References: <245843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245843/commits/5ffd5a2353bdeeedb07a5dc61de007c0ed49ac1c
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Christina Sørensen <christina@cafkafk.com>
---
 pkgs/tools/misc/zetta/default.nix | 60 +++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  4 +++
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/tools/misc/zetta/default.nix

diff --git a/pkgs/tools/misc/zetta/default.nix b/pkgs/tools/misc/zetta/default.nix
new file mode 100644
index 000000000000..653b7075a5a0
--- /dev/null
+++ b/pkgs/tools/misc/zetta/default.nix
@@ -0,0 +1,60 @@
+{ lib
+, gitSupport ? true
+, stdenv
+, fetchFromGitHub
+, rustPlatform
+, cmake
+, pandoc
+, pkg-config
+, zlib
+, Security
+, libiconv
+, installShellFiles
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "zetta";
+  version = "unstable-2023-06-16";
+
+  src = fetchFromGitHub {
+    owner = "syphar";
+    repo = "zetta";
+    rev = "0f39fffa164b62d97d599cd718bee81ca080ed56";
+    hash = "sha256-2pNp1AHPZCvLt5de8+OJfazi8WmApLbPMgCF/kIXV90=";
+  };
+
+  cargoHash = "sha256-qgZhp6EkgSma/hdakaE65VkH4UbwLkxav7a9xnWJDhs=";
+
+  nativeBuildInputs = [ cmake pkg-config installShellFiles pandoc ];
+  buildInputs = [ zlib ]
+    ++ lib.optionals stdenv.isDarwin [ libiconv Security ];
+
+  buildNoDefaultFeatures = true;
+  buildFeatures = lib.optional gitSupport "git";
+
+  outputs = [ "out" "man" ];
+
+  # BLOCKED: upstream has to update man/exa.1.md to man/zetta.1.md etc.
+  # BLOCKED: upstream has to update completions
+  postInstall = ''
+    pandoc --standalone -f markdown -t man man/exa.1.md > man/zetta.1
+    pandoc --standalone -f markdown -t man man/exa_colors.5.md > man/zetta_colors.5
+    installManPage man/zetta.1 man/zetta_colors.5
+    # installShellCompletion \
+    #   --bash completions/bash/exa \
+    #   --fish completions/fish/exa.fish \
+    #   --zsh completions/zsh/_exa
+  '';
+
+  meta = with lib; {
+    description = "Replacement for 'ls' written in Rust";
+    longDescription = ''
+      zetta builds on the awesome foundation of exa so we can add more features.
+      When exa becomes maintained again, features could be merged back.
+    '';
+    changelog = "https://github.com/syphar/zetta/releases";
+    homepage = "https://github.com/syphar/zetta";
+    license = licenses.mit;
+    maintainers = with maintainers; [ cafkafk ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f396085da5ad..b42bd4f96ecd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7757,6 +7757,10 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
+  zetta = callPackage ../tools/misc/zetta {
+    inherit (darwin.apple_sdk.frameworks) Security;
+  };
+
   exactaudiocopy = callPackage ../applications/audio/exact-audio-copy { };
 
   exempi = callPackage ../development/libraries/exempi { };
