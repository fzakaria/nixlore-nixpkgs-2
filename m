From: "oluceps" <mn1.674927211@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hysteria: init at 1.1.0
Date: Mon, 01 Aug 2022 15:56:46 +0000
Message-ID: <184587.patch.50750aae5891@nixpkgs.nixlore.dev>
In-Reply-To: <184587@nixpkgs.nixlore.dev>
References: <184587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184587/commits/50750aae5891b795af951892c07d01c52d4b53e9
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix            |  6 +++++
 pkgs/tools/networking/hysteria/default.nix | 29 ++++++++++++++++++++++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/tools/networking/hysteria/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d70d89137dd3..a0f665c3c2ec 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9633,6 +9633,12 @@
     githubId = 1237862;
     name = "Ollie Bunting";
   };
+  oluceps = {
+    email = "mn1.674927211@gmail.com";
+    github = "oluceps";
+    githubId = 35628088;
+    name = "oluceps";
+  };
   olynch = {
     email = "owen@olynch.me";
     github = "olynch";
diff --git a/pkgs/tools/networking/hysteria/default.nix b/pkgs/tools/networking/hysteria/default.nix
new file mode 100644
index 000000000000..a467b083c254
--- /dev/null
+++ b/pkgs/tools/networking/hysteria/default.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+}:
+buildGoModule rec {
+  pname = "hysteria";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "HyNetwork";
+    repo = "${pname}";
+    rev = "v${version}";
+    sha256 = "sha256-V+umf7+qRANSNsMrU1Vij3ni6ayq/d41xSy3o+7sEHQ=";
+  };
+
+  vendorSha256 = "sha256-oxCZ4+E3kffHr8ca9BKCSYcSWQ8jwpzrFs0fvCvZyJE=";
+  proxyVendor = true;
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "feature-packed proxy & relay utility optimized for lossy, unstable connections";
+    homepage = "https://github.com/HyNetwork/hysteria";
+    license = licenses.mit;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ oluceps ];
+  };
+}
