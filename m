From: "Arik Grahl" <mail@arik-grahl.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] konf: init at 0.2.0
Date: Sun, 11 Sep 2022 09:01:05 +0000
Message-ID: <190760.patch.08b6da8c089a@nixpkgs.nixlore.dev>
In-Reply-To: <190760@nixpkgs.nixlore.dev>
References: <190760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190760/commits/08b6da8c089a30d1e8c6d6b3db5e50047d8f89bf
X-GitHub-Login: arikgrahl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/konf/default.nix | 24 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/tools/konf/default.nix

diff --git a/pkgs/development/tools/konf/default.nix b/pkgs/development/tools/konf/default.nix
new file mode 100644
index 000000000000..846595a9c8e0
--- /dev/null
+++ b/pkgs/development/tools/konf/default.nix
@@ -0,0 +1,24 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "konf";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    rev    = "main";
+    owner  = "SimonTheLeg";
+    repo   = "konf-go";
+    sha256 = "sha256-UeuR7lsNG2Y0hdpQA5NXBUlSvYeixyKS73N95z5TZ7k=";
+  };
+
+  vendorSha256 = "sha256-sB3j19HrTtaRqNcooqNy8vBvuzxxyGDa7MOtiGoVgN8=";
+
+  meta = with lib; {
+    description = "Lightweight and blazing fast kubeconfig manager which allows to use different kubeconfigs at the same time";
+    homepage = "https://github.com/SimonTheLeg/konf-go";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ arikgrahl ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dfe89a1f8613..a0171239287d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15067,6 +15067,8 @@ with pkgs;
 
   kona = callPackage ../development/interpreters/kona {};
 
+  konf = callPackage ../development/tools/konf { };
+
   lolcode = callPackage ../development/interpreters/lolcode { };
 
   love_0_10 = callPackage ../development/interpreters/love/0.10.nix { };
