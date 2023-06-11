From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ain: init at 1.3.0
Date: Sun, 11 Jun 2023 01:26:04 +0000
Message-ID: <237139.patch.9365ef23e9d8@nixpkgs.nixlore.dev>
In-Reply-To: <237139@nixpkgs.nixlore.dev>
References: <237139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237139/commits/9365ef23e9d8b93c898047a0d54dd5e99eb3c4af
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/jonaslu/ain
---
 pkgs/tools/networking/ain/default.nix | 32 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/tools/networking/ain/default.nix

diff --git a/pkgs/tools/networking/ain/default.nix b/pkgs/tools/networking/ain/default.nix
new file mode 100644
index 000000000000..cd8d518c0605
--- /dev/null
+++ b/pkgs/tools/networking/ain/default.nix
@@ -0,0 +1,32 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+}:
+
+buildGoModule rec {
+  pname = "ain";
+  version = "1.3.0";
+
+  src = fetchFromGitHub {
+    owner = "jonaslu";
+    repo = "ain";
+    rev = "v${version}";
+    hash = "sha256-QBtnVtTGONbYToGhZ0L4CZ3o2hViEN1l94ZKJHVMd1w=";
+  };
+
+  vendorHash = "sha256-eyB+0D0+4hHG4yKDj/m9QB+8YTyv+por8fTyu/WcZyg=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=main.gitSha=${src.rev}"
+  ];
+
+  meta = with lib; {
+    description = "A HTTP API client for the terminal";
+    homepage = "https://github.com/jonaslu/ain";
+    changelog = "https://github.com/jonaslu/ain/releases/tag/${src.rev}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ figsoda ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ac889474701d..e1ed213f0781 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1454,6 +1454,8 @@ with pkgs;
 
   aide = callPackage ../tools/security/aide { };
 
+  ain = callPackage ../tools/networking/ain { };
+
   aioblescan = with python3Packages; toPythonApplication aioblescan;
 
   aiodnsbrute = callPackage ../tools/security/aiodnsbrute { };
