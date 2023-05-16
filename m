From: "ElnuDev" <elnu@elnu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fantasia-archive: init at 0.1.10
Date: Tue, 16 May 2023 19:43:37 +0000
Message-ID: <232290.patch.4b7f3137d810@nixpkgs.nixlore.dev>
In-Reply-To: <232290@nixpkgs.nixlore.dev>
References: <232290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232290/commits/4b7f3137d8106cb9416b3c3b3852f245217e3116
X-GitHub-Login: ElnuDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../office/fantasia-archive/default.nix       | 30 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/applications/office/fantasia-archive/default.nix

diff --git a/pkgs/applications/office/fantasia-archive/default.nix b/pkgs/applications/office/fantasia-archive/default.nix
new file mode 100644
index 000000000000..9263e90fc5cc
--- /dev/null
+++ b/pkgs/applications/office/fantasia-archive/default.nix
@@ -0,0 +1,30 @@
+{ lib
+, buildNpmPackage
+, fetchFromGitHub
+, nodePackages
+}:
+
+buildNpmPackage rec {
+  pname = "fantasia-archive";
+  version = "0.1.10";
+
+  src = fetchFromGitHub {
+    owner = "Elvanos";
+    repo = "fantasia-archive";
+    rev = "v${version}";
+    hash = "sha256-LOC/LY8ZG9Mtm7nTqqJ0s125NCrY3p3BZ2aw+hClIUg=";
+  };
+
+  nativeBuildInputs = [ nodePackages.node-gyp-build ];
+
+  npmDepsHash = "sha256-6GWEnU5xQPfQbRita4cYR4h6GOgwozj8Yt3VJopU8jU=";
+
+  meta = with lib; {
+    description = "100% free, powerful & feature-rich offline worldbuilding tool that runs on your computer!";
+    homepage = "https://fantasiaarchive.com/";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ elnudev ];
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dea38435f0a3..c38df4a9736d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -551,6 +551,8 @@ with pkgs;
 
   expressvpn = callPackage ../applications/networking/expressvpn { };
 
+  fantasia-archive = callPackage ../applications/office/fantasia-archive { };
+
   figma-agent = callPackage ../applications/graphics/figma-agent { };
 
   figma-linux = callPackage ../applications/graphics/figma-linux { };
