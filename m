From: "nat-418" <93013864+nat-418@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lmt: init at unstable-2021-04-21
Date: Mon, 22 May 2023 20:20:39 +0000
Message-ID: <233489.patch.ee25026fbdec@nixpkgs.nixlore.dev>
In-Reply-To: <233489@nixpkgs.nixlore.dev>
References: <233489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233489/commits/ee25026fbdece73124b25bcf14861f4155de50b0
X-GitHub-Login: nat-418
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/lmt/default.nix | 27 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/tools/lmt/default.nix

diff --git a/pkgs/development/tools/lmt/default.nix b/pkgs/development/tools/lmt/default.nix
new file mode 100644
index 000000000000..3a2abc14d6e9
--- /dev/null
+++ b/pkgs/development/tools/lmt/default.nix
@@ -0,0 +1,27 @@
+{ lib, buildGoPackage, fetchFromGitHub }:
+
+buildGoPackage {
+  pname = "lmt";
+  version = "unstable-2021-04-21";
+
+  goPackagePath = "main";
+
+  src = fetchFromGitHub {
+    owner = "driusan";
+    repo = "lmt";
+    rev = "a940ba5299babf61ab6dfc72f308ea362cb6e4ec";
+    sha256 = "0jpiv9xm8wbi8rdfkkqfhqmjqqfzzhbwwh9m2n52cy4dxbfs8wbh";
+  };
+
+  postInstall = ''
+    mv $out/bin/main $out/bin/lmt
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/driusan/lmt";
+    description = "A literate programming tool for Markdown";
+    license = licenses.mit;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ nat-418 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c6bf4993f8a4..2ddba42d81de 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -40440,6 +40440,8 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) CoreFoundation Security;
   };
 
+  lmt = callPackage ../development/tools/lmt { };
+
   xcolor = callPackage ../tools/graphics/xcolor { };
 
   xcfun = callPackage ../development/libraries/science/chemistry/xcfun { };
