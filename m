From: "oluceps" <mn1.674927211@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hysteria: init at 1.1.0
Date: Mon, 01 Aug 2022 15:36:31 +0000
Message-ID: <184580.patch.0756ca661a6e@nixpkgs.nixlore.dev>
In-Reply-To: <184580@nixpkgs.nixlore.dev>
References: <184580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184580/commits/0756ca661a6e9c9fcec6fa0289f9872e8d86a8f7
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix            |  6 ++++
 pkgs/tools/networking/hysteria/default.nix | 38 ++++++++++++++++++++++
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/tools/networking/hysteria/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d70d89137dd3..ec857dd05d11 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9633,6 +9633,12 @@
     githubId = 1237862;
     name = "Ollie Bunting";
   };
+  oluceps = {
+    email = "mn1.674927211@gmail.com";
+    github = "oluceps";
+    githubID = 35628088;
+    name = "oluceps";
+  };
   olynch = {
     email = "owen@olynch.me";
     github = "olynch";
diff --git a/pkgs/tools/networking/hysteria/default.nix b/pkgs/tools/networking/hysteria/default.nix
new file mode 100644
index 000000000000..51fea0418331
--- /dev/null
+++ b/pkgs/tools/networking/hysteria/default.nix
@@ -0,0 +1,38 @@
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
+  #  postPatch = ''
+  #    # rm test
+  #    rm pkg/acl/engine_test.go
+  #    rm pkg/acl/entry_test.go
+  #  '';
+  
+  meta = with lib; {
+    description = ''
+      Hysteria is a feature-packed proxy & relay
+      utility optimized for lossy, unstable connections
+      powered by a customized QUIC protocol
+    '';
+    homepage = "https://github.com/HyNetwork/hysteria";
+    license = licenses.mit;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ oluceps ];
+  };
+}
