From: "Mark Sagi-Kazar" <mark.sagikazar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xk6: init at 0.6.1
Date: Sun, 06 Mar 2022 14:51:40 +0000
Message-ID: <163018.patch.ae17257ea319@nixpkgs.nixlore.dev>
In-Reply-To: <163018@nixpkgs.nixlore.dev>
References: <163018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163018/commits/ae17257ea319e11bb062383f600520dc7b615e93
X-GitHub-Login: sagikazarmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Mark Sagi-Kazar <mark.sagikazar@gmail.com>
---
 pkgs/development/tools/k6/xk6.nix | 32 +++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  4 ++++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/tools/k6/xk6.nix

diff --git a/pkgs/development/tools/k6/xk6.nix b/pkgs/development/tools/k6/xk6.nix
new file mode 100644
index 000000000000..c08b184c79f1
--- /dev/null
+++ b/pkgs/development/tools/k6/xk6.nix
@@ -0,0 +1,32 @@
+{ lib, buildGoModule, fetchFromGitHub, makeWrapper, go }:
+
+buildGoModule rec {
+  pname = "xk6";
+  version = "0.6.1";
+
+  src = fetchFromGitHub {
+    owner = "grafana";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-3jA4e7EL/7wMETjX15JMmTMLCb+b+4MW6XhHeyj+dO8=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  subPackages = [ "./cmd/xk6" ];
+
+  vendorSha256 = null;
+
+  doCheck = false;
+
+  postInstall = ''
+    wrapProgram $out/bin/xk6 --prefix PATH : ${lib.makeBinPath [ go ]}
+  '';
+
+  meta = with lib; {
+    description = "Build k6 with extensions";
+    homepage = "https://k6.io/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ sagikazarmark ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 575ca2a4c020..6b32da3fe0d0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7078,6 +7078,10 @@ with pkgs;
 
   k6 = callPackage ../development/tools/k6 { };
 
+  xk6 = callPackage ../development/tools/k6/xk6.nix {
+      go = go_1_17;
+  };
+
   l2md = callPackage ../tools/text/l2md { };
 
   lab = callPackage ../applications/version-management/git-and-tools/lab { };
