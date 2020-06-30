From: "Paul Peregud" <paulperegud@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] bee: init at 0.1.0
Date: Tue, 30 Jun 2020 11:08:01 +0000
Message-ID: <91825.patch.2f339ced5704@nixpkgs.nixlore.dev>
In-Reply-To: <91825@nixpkgs.nixlore.dev>
References: <91825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91825/commits/2f339ced57045e9c30679cf7b12e91b20fd5db51
X-GitHub-Login: paulperegud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/bee/default.nix | 26 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/applications/networking/bee/default.nix

diff --git a/pkgs/applications/networking/bee/default.nix b/pkgs/applications/networking/bee/default.nix
new file mode 100644
index 000000000000..95e392d6d076
--- /dev/null
+++ b/pkgs/applications/networking/bee/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "bee";
+  version = "0.1.0";
+
+  subPackages = [
+    "cmd/bee"
+  ];
+
+  vendorSha256 = "1a9fmf5c3asvylcb0ixlwb6jk2z5hzdaa6yffg1pjvq9rx92jbjy";
+
+  src = fetchFromGitHub {
+    owner = "ethersphere";
+    repo = "bee";
+    rev = "v${version}";
+    sha256 = "1iwwhs2zm8ml484sc0d7smmmp1x893zjafr1mnaswl8pxg0lnm2l";
+  };
+
+  meta = with stdenv.lib; {
+    homepage = "https://swarm-gateways.net/bzz:/docs.swarm.eth/";
+    description = "Ethereum Swarm Bee";
+    license = with licenses; [ bsd3 ];
+    maintainers = with maintainers; [ paulperegud ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 010f5c489e15..6b56eb6a6569 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2369,6 +2369,8 @@ in
 
   beanstalkd = callPackage ../servers/beanstalkd { };
 
+  bee = callPackage ../applications/networking/bee { };
+
   beets = callPackage ../tools/audio/beets {
     pythonPackages = python3Packages;
   };
