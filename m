From: "David Arnold" <david.arnold@iohk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kusk: init at 1.5.4
Date: Thu, 24 Aug 2023 14:47:34 +0000
Message-ID: <251188.patch.33739092d736@nixpkgs.nixlore.dev>
In-Reply-To: <251188@nixpkgs.nixlore.dev>
References: <251188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251188/commits/33739092d73676e43412c1158141db3ddfc0b5c1
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/kusk/default.nix       | 28 +++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/applications/networking/cluster/kusk/default.nix

diff --git a/pkgs/applications/networking/cluster/kusk/default.nix b/pkgs/applications/networking/cluster/kusk/default.nix
new file mode 100644
index 0000000000000..af7fd379fe82e
--- /dev/null
+++ b/pkgs/applications/networking/cluster/kusk/default.nix
@@ -0,0 +1,28 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+}:
+
+buildGoModule rec {
+  pname = "kusk";
+  version = "1.5.4";
+
+  src = fetchFromGitHub {
+    owner = "kubeshop";
+    repo = "kusk-gateway";
+    rev = "v${version}";
+    hash = "sha256-6P7xY3NJJdH+84b18aOgpVYFO9maYd57NWF3+wYogYo=";
+  };
+
+  vendorHash = "sha256-2KCx/u4vNlhuPwZUUlJWI1z2/iLVghpdWuWWPDTGoiA=";
+
+  ldflags = [ "-s" "-w" ];
+
+  meta = with lib; {
+    description = "Kusk-gateway is an OpenAPI-driven API Gateway for Kubernetes";
+    homepage = "https://github.com/kubeshop/kusk-gateway";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ];
+    mainProgram = "kusk";
+  };
+}
