From: "Abin Simon" <mail@meain.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wsl: init at 4.5.0
Date: Wed, 11 Oct 2023 08:07:05 +0000
Message-ID: <260388.patch.a93abc5f418c@nixpkgs.nixlore.dev>
In-Reply-To: <260388@nixpkgs.nixlore.dev>
References: <260388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260388/commits/a93abc5f418c489894215b4440b9695471163f3b
X-GitHub-Login: meain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ws/wsl/package.nix | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/ws/wsl/package.nix

diff --git a/pkgs/by-name/ws/wsl/package.nix b/pkgs/by-name/ws/wsl/package.nix
new file mode 100644
index 000000000000..3784cc6649a4
--- /dev/null
+++ b/pkgs/by-name/ws/wsl/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "wsl";
+  version = "4.5.0";
+
+  src = fetchFromGitHub {
+    owner = "bombsimon";
+    repo = "wsl";
+    rev = "v${version}";
+    hash = "sha256-oyTDfYQ+kEfpGUVCB3C1Nkm7f1Udd9+0yw9efy9ijdU=";
+  };
+
+  vendorHash = "sha256-UnfM+KMHw2EPrjnj03RVv3T3wAk/G8f+spg3Vo9tn/4=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "Whitespace Linter - Forces you to use empty lines";
+    homepage = "https://github.com/bombsimon/wsl";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ meain ];
+    mainProgram = "wsl";
+  };
+}
