From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jotdown: init at 0.3.0
Date: Mon, 05 Jun 2023 18:03:08 +0000
Message-ID: <236124.patch.66cd9e425dca@nixpkgs.nixlore.dev>
In-Reply-To: <236124@nixpkgs.nixlore.dev>
References: <236124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236124/commits/66cd9e425dca1bc8feaa772b58b00dc57b6ce6c7
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/hellux/jotdown
---
 pkgs/tools/text/jotdown/default.nix | 26 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/tools/text/jotdown/default.nix

diff --git a/pkgs/tools/text/jotdown/default.nix b/pkgs/tools/text/jotdown/default.nix
new file mode 100644
index 000000000000..dc41f6faf2ec
--- /dev/null
+++ b/pkgs/tools/text/jotdown/default.nix
@@ -0,0 +1,26 @@
+{ lib
+, rustPlatform
+, fetchFromGitHub
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "jotdown";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "hellux";
+    repo = "jotdown";
+    rev = version;
+    hash = "sha256-SdMj2/r/QhmgS1T3Ve4ypQ2nDjoSRkEtWzQCcbFWP5A=";
+  };
+
+  cargoHash = "sha256-OzLPlWZwDEO8TPk79LHCRLtMFxZigaIAbLM75KDqyj4=";
+
+  meta = with lib; {
+    description = "A minimal Djot CLI";
+    homepage = "https://github.com/hellux/jotdown";
+    changelog = "https://github.com/hellux/jotdown/blob/${src.rev}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ figsoda ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7c7ad7578f5d..31359fecf1d9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9003,6 +9003,8 @@ with pkgs;
 
   jot = callPackage ../applications/misc/jot { };
 
+  jotdown = callPackage ../tools/text/jotdown { };
+
   journaldriver = callPackage ../tools/misc/journaldriver { };
 
   jp = callPackage ../development/tools/jp { };
