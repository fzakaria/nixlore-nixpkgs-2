From: "Red Star Over Earth" <rs0vere@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] taskctl: init at 1.4.2
Date: Sat, 16 Sep 2023 08:05:48 +0000
Message-ID: <255438.patch.8f541f7b9b81@nixpkgs.nixlore.dev>
In-Reply-To: <255438@nixpkgs.nixlore.dev>
References: <255438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255438/commits/8f541f7b9b81418ec0b40ba57f649da4b4e5dff6
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/taskctl/package.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/ta/taskctl/package.nix

diff --git a/pkgs/by-name/ta/taskctl/package.nix b/pkgs/by-name/ta/taskctl/package.nix
new file mode 100644
index 000000000000..138c78664583
--- /dev/null
+++ b/pkgs/by-name/ta/taskctl/package.nix
@@ -0,0 +1,27 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+}:
+
+buildGoModule rec {
+  pname = "taskctl";
+  version = "1.4.2";
+
+  src = fetchFromGitHub {
+    owner = pname;
+    repo = pname;
+    rev = version;
+    hash = "sha256-pppUeLc7kZPDYiZRJ+NJDvPlQwRNmDhBpocAQTqtc5A=";
+  };
+
+  vendorHash = "sha256-LYoOp00z8+ifsLvmM7o1/+QVoNJI4+kLuXsNM5KIcnM=";
+
+  ldflags = [ "-w" "-s" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/taskctl/taskctl";
+    description = "Concurrent task runner, developer's routine tasks automation toolkit. Simple modern alternative to GNU Make";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ rs0vere ];
+  };
+}
