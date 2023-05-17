From: "Otavio Salvador" <otavio@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mods: init at 0.1.1
Date: Wed, 17 May 2023 22:30:54 +0000
Message-ID: <232509.patch.6bf92d27b7c3@nixpkgs.nixlore.dev>
In-Reply-To: <232509@nixpkgs.nixlore.dev>
References: <232509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232509/commits/6bf92d27b7c3f3e946c38d03b88ef5e15f578991
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Otavio Salvador <otavio@ossystems.com.br>
---
 pkgs/applications/misc/mods/default.nix | 45 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  4 ++-
 2 files changed, 48 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/misc/mods/default.nix

diff --git a/pkgs/applications/misc/mods/default.nix b/pkgs/applications/misc/mods/default.nix
new file mode 100644
index 000000000000..ee28766c603c
--- /dev/null
+++ b/pkgs/applications/misc/mods/default.nix
@@ -0,0 +1,45 @@
+{ lib
+, buildGoModule
+, installShellFiles
+, fetchFromGitHub
+, gitUpdater
+, testers
+, mods
+}:
+
+buildGoModule rec {
+  pname = "mods";
+  version = "0.1.1";
+
+  src = fetchFromGitHub {
+    owner = "charmbracelet";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-r7j7iMkfkFsohguu2vkhyxUbaMwJQURfUJrnC6yUCFI=";
+  };
+
+  vendorSha256 = "sha256-+0yGFCGd/9bIBjXYp8UPGqKum2di5O1ALMyDSxcVujg=";
+
+  ldflags = [ "-s" "-w" "-X=main.version=${version}" ];
+
+  passthru = {
+    updateScript = gitUpdater {
+      rev-prefix = "v";
+      ignoredVersions = ".(rc|beta).*";
+    };
+
+    tests.version = testers.testVersion {
+      package = mods;
+      command = "mods --version";
+      version = "${version}";
+    };
+  };
+
+  meta = with lib; {
+    description = "Tasty Bubble Mods! AI for the command line, built for pipelines";
+    homepage = "https://github.com/charmbracelet/mods";
+    changelog = "https://github.com/charmbracelet/mods/releases/tag/v${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ otavio ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 165af1d1b129..2eff9bc77a13 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30850,7 +30850,9 @@ with pkgs;
 
   mi2ly = callPackage ../applications/audio/mi2ly { };
 
-  moe =  callPackage ../applications/editors/moe { };
+  mods = callPackage ../applications/misc/mods { };
+
+  moe = callPackage ../applications/editors/moe { };
 
   molsketch = libsForQt5.callPackage ../applications/editors/molsketch { };
 
