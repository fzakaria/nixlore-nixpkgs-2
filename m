From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] modvendor: init at 0.3.0
Date: Wed, 22 Jul 2020 06:20:23 +0000
Message-ID: <93624.patch.040f32bcad75@nixpkgs.nixlore.dev>
In-Reply-To: <93624@nixpkgs.nixlore.dev>
References: <93624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93624/commits/040f32bcad755c79210ab366c4f82543b6458150
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/modvendor/default.nix | 21 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  4 +++-
 2 files changed, 24 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/tools/modvendor/default.nix

diff --git a/pkgs/development/tools/modvendor/default.nix b/pkgs/development/tools/modvendor/default.nix
new file mode 100644
index 000000000000..357f9ddf23ce
--- /dev/null
+++ b/pkgs/development/tools/modvendor/default.nix
@@ -0,0 +1,21 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "modvendor";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "goware";
+    repo = "modvendor";
+    rev = "v${version}";
+    sha256 = "1pdh2ck40b2z2www38a86snp65n5dg2w4zbabh6d4g29gq668wyr";
+  };
+
+  vendorSha256 = null;
+
+  meta = with lib; {
+    homepage = "https://github.com/goware/modvendor";
+    description = "Simple tool to copy additional module files into a local vendor folder";
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4ba74b4ae62f..42e6cdb7f5ea 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5331,6 +5331,8 @@ in
 
   modsecurity_standalone = callPackage ../tools/security/modsecurity { };
 
+  modvendor = callPackage ../development/tools/modvendor { };
+
   molly-guard = callPackage ../os-specific/linux/molly-guard { };
 
   moneyplex = callPackage ../applications/office/moneyplex { };
@@ -7342,7 +7344,7 @@ in
   uget = callPackage ../tools/networking/uget { };
 
   uget-integrator = callPackage ../tools/networking/uget-integrator { };
-  
+
   ugrep = callPackage ../tools/text/ugrep { };
 
   uif2iso = callPackage ../tools/cd-dvd/uif2iso { };
