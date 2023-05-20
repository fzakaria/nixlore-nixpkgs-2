From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-exploitdb: init at 0.4.5
Date: Sat, 20 May 2023 19:53:15 +0000
Message-ID: <233082.patch.4a6077e77f54@nixpkgs.nixlore.dev>
In-Reply-To: <233082@nixpkgs.nixlore.dev>
References: <233082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233082/commits/4a6077e77f54582de7ee1d938061ddc1903ece61
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/go-exploitdb/default.nix | 32 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/tools/security/go-exploitdb/default.nix

diff --git a/pkgs/tools/security/go-exploitdb/default.nix b/pkgs/tools/security/go-exploitdb/default.nix
new file mode 100644
index 000000000000..345b40fbaf14
--- /dev/null
+++ b/pkgs/tools/security/go-exploitdb/default.nix
@@ -0,0 +1,32 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+}:
+
+buildGoModule rec {
+  pname = "go-exploitdb";
+  version = "0.4.5";
+
+  src = fetchFromGitHub {
+    owner = "vulsio";
+    repo = "go-exploitdb";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-iBOpgeL/cLoQufla0MpQs/0icRWUj1HngnAwOcKLSsQ=";
+  };
+
+  vendorHash = "sha256-e+E8qcc5sRlb9clOFUrOzVwJlp3AFnZ6/lNAxaBe+hQ=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=github.com/vulsio/go-exploitdb/config.Version=${version}"
+  ];
+
+  meta = with lib; {
+    description = "Tool for searching Exploits from Exploit Databases, etc";
+    homepage = "https://github.com/vulsio/go-exploitdb";
+    changelog = "https://github.com/vulsio/go-exploitdb/releases/tag/v${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index be33c1d3d065..778ec87f7fe6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35698,6 +35698,8 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) IOKit;
   };
 
+  go-exploitdb = callPackage ../tools/security/go-exploitdb { };
+
   groestlcoin  = libsForQt5.callPackage ../applications/blockchains/groestlcoin {
     boost = boost17x;
     withGui = true;
