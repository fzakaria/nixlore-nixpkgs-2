From: "Souvik Sen" <nixpkgs-commits@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jfrog-cli: init at 1.43.2
Date: Thu, 21 Jan 2021 13:44:25 +0000
Message-ID: <110339.patch.23d72b12a450@nixpkgs.nixlore.dev>
In-Reply-To: <110339@nixpkgs.nixlore.dev>
References: <110339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110339/commits/23d72b12a450260ea9043a5051dab75a01e3b9e4
X-GitHub-Login: invokesus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/misc/jfrog-cli/default.nix          | 37 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/tools/misc/jfrog-cli/default.nix

diff --git a/pkgs/development/tools/misc/jfrog-cli/default.nix b/pkgs/development/tools/misc/jfrog-cli/default.nix
new file mode 100644
index 000000000000..ae72f58069f6
--- /dev/null
+++ b/pkgs/development/tools/misc/jfrog-cli/default.nix
@@ -0,0 +1,37 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "jfrog-cli";
+  version = "1.43.2";
+
+  src = fetchFromGitHub {
+    owner = "jfrog";
+    repo = "jfrog-cli";
+    rev = "v${version}";
+    sha256 = "0gc8a4cpzcpa3mrqzhba4xx0316z030q71bpxlslivxg5xpvgq0v";
+  };
+
+  CGO_ENABLED = 0;
+
+  vendorSha256 = "1imlc8vmhph9gy4c9xyr2czfyh42p9crh37h5axc5939lnn4x9z6";
+
+  # Extracted from build/build.sh.
+  buildFlagsArray = [
+    "-ldflags=-s -w -extldflags '-static'"
+  ];
+
+  # Most of them seem to require network access.
+  doCheck = false;
+
+  postInstall = ''
+    mv $out/bin/jfrog-cli $out/bin/jfrog
+    ln -s $out/bin/jfrog $out/bin/jfrog-cli
+  '';
+
+  meta = with lib; {
+    description = "A client that provides a simple interface that automates access to the JFrog products";
+    homepage = "https://github.com/jfrog/jfrog-cli";
+    license = licenses.asl20;
+    maintainers = [ teams.deshaw.members ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2ecb5d9dd090..4aded7be8a8b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2416,6 +2416,8 @@ in
 
   jellyfin-mpv-shim = python3Packages.callPackage ../applications/video/jellyfin-mpv-shim { };
 
+  jfrog-cli = callPackage ../development/tools/misc/jfrog-cli { };
+
   jotta-cli = callPackage ../applications/misc/jotta-cli { };
 
   jwt-cli = callPackage ../tools/security/jwt-cli {
