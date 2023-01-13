From: "Jeremy Gonyea" <jeremy.gonyea@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ddev: init at 1.21.4
Date: Fri, 13 Jan 2023 20:39:06 +0000
Message-ID: <210579.patch.23818596be5f@nixpkgs.nixlore.dev>
In-Reply-To: <210579@nixpkgs.nixlore.dev>
References: <210579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210579/commits/23818596be5f36b00415b63914b16c067a077a1a
X-GitHub-Login: jgonyea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/ddev/default.nix           | 45 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/applications/virtualization/ddev/default.nix

diff --git a/pkgs/applications/virtualization/ddev/default.nix b/pkgs/applications/virtualization/ddev/default.nix
new file mode 100644
index 000000000000..85a8df0821de
--- /dev/null
+++ b/pkgs/applications/virtualization/ddev/default.nix
@@ -0,0 +1,45 @@
+{ lib
+, buildGoPackage
+, docker
+, docker-compose
+, fetchFromGitHub
+, testers
+, ddev }:
+
+buildGoPackage rec {
+  pname = "ddev";
+  version = "1.21.4";
+  goPackagePath = "github.com/drud/ddev";
+
+  src = fetchFromGitHub {
+    owner = "drud";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "XmvknKHVN/qebJfdX2bL+CZ/czZ2H0OFJz7/ofySoeU=";
+  };
+
+  vendorHash = null;
+
+  ldflags = [
+    "-s" "-w"
+    "-X github.com/drud/ddev/pkg/versionconstants.DdevVersion=${src.rev}"
+  ];
+
+  buildInputs = [
+    docker
+    docker-compose
+  ];
+
+  passthru.tests.version = testers.testVersion {
+    package = ddev;
+    command = "HOME=$(mktemp -d) ddev --version";
+    version = "v${version}";
+  };
+
+  meta = with lib; {
+    description = "Docker-based local PHP + Node.js web development environments";
+    homepage = "https://ddev.readthedocs.io";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ jgonyea ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f50f92d1994d..bed020a21124 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6806,6 +6806,8 @@ with pkgs;
 
   d2 = callPackage ../tools/text/d2 { };
 
+  ddev = callPackage ../applications/virtualization/ddev { };
+
   easeprobe = callPackage ../tools/misc/easeprobe { };
 
   emscripten = callPackage ../development/compilers/emscripten {
