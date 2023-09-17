From: "Red Star Over Earth" <rs0vere@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zyre: init at 2.0.1
Date: Sun, 17 Sep 2023 09:02:48 +0000
Message-ID: <255621.patch.b98424c20307@nixpkgs.nixlore.dev>
In-Reply-To: <255621@nixpkgs.nixlore.dev>
References: <255621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255621/commits/b98424c20307483cc1cfc0a695755b288e0b6e39
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zy/zyre/package.nix | 34 ++++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/zy/zyre/package.nix

diff --git a/pkgs/by-name/zy/zyre/package.nix b/pkgs/by-name/zy/zyre/package.nix
new file mode 100644
index 000000000000..ed4aa69f19f8
--- /dev/null
+++ b/pkgs/by-name/zy/zyre/package.nix
@@ -0,0 +1,34 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, czmq
+}:
+
+stdenv.mkDerivation rec {
+  pname = "zyre";
+  version = "2.0.1";
+
+  src = fetchFromGitHub {
+    owner = "zeromq";
+    repo = "zyre";
+    rev = "v${version}";
+    hash = "sha256-sIsqOgw0Xo6nCzDT81YZNz4FPYhSa/5W2UPz2CnAec4=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    czmq
+  ];
+
+  meta = with lib; {
+    description = "An open-source framework for proximity-based peer-to-peer applications";
+    homepage = "https://github.com/zeromq/zyre";
+    changelog = "https://github.com/zeromq/zyre/blob/${src.rev}/NEWS";
+    license = licenses.mpl20;
+    maintainers = with maintainers; [ rs0vere ];
+  };
+}
