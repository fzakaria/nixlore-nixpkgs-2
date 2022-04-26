From: "Akshay Mankar" <itsakshaymankar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] abra: init at 0.4.1-alpha
Date: Tue, 26 Apr 2022 06:40:44 +0000
Message-ID: <170381.patch.4c30f096386e@nixpkgs.nixlore.dev>
In-Reply-To: <170381@nixpkgs.nixlore.dev>
References: <170381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170381/commits/4c30f096386ed0512692da0970f2e0759ee2e245
X-GitHub-Login: akshaymankar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/coop-cloud/abra.nix    | 26 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/applications/networking/cluster/coop-cloud/abra.nix

diff --git a/pkgs/applications/networking/cluster/coop-cloud/abra.nix b/pkgs/applications/networking/cluster/coop-cloud/abra.nix
new file mode 100644
index 000000000000..93d49e067a37
--- /dev/null
+++ b/pkgs/applications/networking/cluster/coop-cloud/abra.nix
@@ -0,0 +1,26 @@
+{ buildGoModule, fetchFromGitea, lib, srcOnly }:
+
+buildGoModule rec {
+  pname = "abra";
+  version = "0.4.1-alpha";
+  src = fetchFromGitea {
+    domain = "git.coopcloud.tech";
+    owner = "coop-cloud";
+    repo = "abra";
+    rev = "${version}";
+    sha256 = "sha256-HSAWnwxMsX09PdPy2AyQGprV1fRN+lG+a67L+xd3GlA=";
+  };
+  vendorSha256 = "sha256-2o7GPEStjdBEY2RMhApMTPjrC5H/B9c3s1B2t2pTh+A=";
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.Version=${version}"
+  ];
+  meta = with lib; {
+    description = "The Co-op Cloud command-line utility belt 🎩🐇";
+    homepage = "https://coopcloud.tech";
+    downloadPage = "https://coopcloud.tech/abra";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ akshaymankar ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bfed559ece1e..34bc8304c159 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24912,6 +24912,8 @@ with pkgs;
 
   abook = callPackage ../applications/misc/abook { };
 
+  abra = callPackage ../applications/networking/cluster/coop-cloud/abra.nix { };
+
   acd-cli = callPackage ../applications/networking/sync/acd_cli {
     inherit (python3Packages)
       buildPythonApplication appdirs colorama python-dateutil
