From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtree: init at 1.7.45
Date: Sun, 11 Jun 2023 19:34:42 +0000
Message-ID: <237239.patch.7050ecf7c00a@nixpkgs.nixlore.dev>
In-Reply-To: <237239@nixpkgs.nixlore.dev>
References: <237239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237239/commits/7050ecf7c00a1d5b4df2a5ee9ed720ec93639136
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ddddddO/gtree
---
 pkgs/tools/text/gtree/default.nix | 46 +++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  2 ++
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/tools/text/gtree/default.nix

diff --git a/pkgs/tools/text/gtree/default.nix b/pkgs/tools/text/gtree/default.nix
new file mode 100644
index 000000000000..efe337c3d462
--- /dev/null
+++ b/pkgs/tools/text/gtree/default.nix
@@ -0,0 +1,46 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, testers
+, gtree
+}:
+
+buildGoModule rec {
+  pname = "gtree";
+  version = "1.7.45";
+
+  src = fetchFromGitHub {
+    owner = "ddddddO";
+    repo = "gtree";
+    rev = "v${version}";
+    hash = "sha256-XQJSc2BrWDXuG5I9cMUDY2Y2sTsolNBZ1zu8ci9To7k=";
+  };
+
+  vendorHash = "sha256-WI6li9q3AuWm6MP7Y1TL9TjcZozX6czgdXNRbLlu590=";
+
+  subPackages = [
+    "cmd/gtree"
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=main.Version=${version}"
+    "-X=main.Revision=${src.rev}"
+  ];
+
+  passthru.tests = {
+    version = testers.testVersion {
+      package = gtree;
+      command = "gtree version";
+    };
+  };
+
+  meta = with lib; {
+    description = "Generate directory trees and directories using Markdown or programmatically";
+    homepage = "https://github.com/ddddddO/gtree";
+    changelog = "https://github.com/ddddddO/gtree/releases/tag/${src.rev}";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ figsoda ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7f67cc44b5eb..74cdb94e0e58 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18675,6 +18675,8 @@ with pkgs;
 
   gtranslator = callPackage ../tools/text/gtranslator { };
 
+  gtree = callPackage ../tools/text/gtree { };
+
   guff = callPackage ../tools/graphics/guff { };
 
   guile-hall = callPackage ../development/tools/guile/guile-hall { };
