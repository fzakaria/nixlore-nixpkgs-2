From: "Mostly Void" <7rat13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pocketbase: init at 0.4.2
Date: Tue, 16 Aug 2022 21:23:26 +0000
Message-ID: <187024.patch.1dfa76fa30aa@nixpkgs.nixlore.dev>
In-Reply-To: <187024@nixpkgs.nixlore.dev>
References: <187024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187024/commits/1dfa76fa30aacc20ef5b7e6f8a1bc6352808b349
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/pocketbase/default.nix | 39 +++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/development/web/pocketbase/default.nix

diff --git a/pkgs/development/web/pocketbase/default.nix b/pkgs/development/web/pocketbase/default.nix
new file mode 100644
index 000000000000..7e8ecb737055
--- /dev/null
+++ b/pkgs/development/web/pocketbase/default.nix
@@ -0,0 +1,39 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+}:
+buildGoModule rec {
+  pname = "pocketbase";
+  version = "0.4.2";
+
+  src = fetchFromGitHub {
+    owner = "pocketbase";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-uDseJmuK6SI3e2ICqr8SJ0iKOVCXONueZUJ6J8MKwYE=";
+  };
+
+  vendorSha256 = "sha256-8IiY/gjK8m2ntOXyG84HMiyT4GK3CgDTRG1DB+v0jAs=";
+
+  # This is the released subpackage from upstream repo
+  subPackages = [ "examples/base" ];
+
+  CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/pocketbase/pocketbase.Version=${version}"
+  ];
+
+  postInstall = ''
+    mv $out/bin/base $out/bin/pocketbase
+  '';
+
+  meta = with lib; {
+    description = "Open Source realtime backend in 1 file";
+    homepage = "https://github.com/pocketbase/pocketbase";
+    license = licenses.mit;
+    maintainers = with maintainers; [ dit7ya ];
+  };
+}
