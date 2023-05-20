From: "lasers" <lasers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: trrntzip, romvault
Date: Sat, 20 May 2023 16:56:46 +0000
Message-ID: <233049.c1555951694@nixpkgs.nixlore.dev>
In-Reply-To: <233049@nixpkgs.nixlore.dev>
References: <233049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233049#issuecomment-1555951694
X-GitHub-Login: lasers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want to try this, here's a diff to start this.
```diff
commit 56ad91abc53d27c630e45d6b77d212fa47f7eeac
Author: lasers <lasers@users.noreply.github.com>
Date:   Sat May 20 11:53:23 2023 -0500

    wip

diff --git a/pkgs/tools/archivers/trrntzip/default.nix b/pkgs/tools/archivers/trrntzip/default.nix
new file mode 100644
index 00000000..4e62bc4
--- /dev/null
+++ b/pkgs/tools/archivers/trrntzip/default.nix
@@ -0,0 +1,45 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, buildDotnetPackage
+, dotnetPackages
+, pkg-config
+}:
+
+buildDotnetPackage rec {
+  pname = "trrntzip";
+  version = "3.2.1";
+
+  src = fetchFromGitHub {
+    owner = "RomVault";
+    repo = "RVWorld";
+    rev = "${version}";
+    sha256 = "sha256-Rx+tviE6M+PrkQ9ubYXEoMG+41SZ14P4I2XhYzn8oZk=";
+  };
+
+  xBuildFiles = [
+    "Trrntzip/Trrntzip.csproj"
+    "TrrntZipCMD/TrrntZipCMD.csproj"
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+  ];
+
+  propagatedBuildInputs = [
+  ];
+
+  # checkInputs = [
+  #   dotnetPackages.NUnit
+  #   dotnetPackages.NUnitRunners
+  # ];
+
+  meta = with lib; {
+    homepage = "https://www.romvault.com/trrntzip/";
+    description = "";
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 820de96..272fd9d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1671,6 +1671,8 @@ with pkgs;
 
   redfang = callPackage ../tools/networking/redfang { };
 
+  trrntzip = callPackage ../tools/archivers/trrntzip { };
+
   s0ix-selftest-tool = callPackage ../tools/system/s0ix-selftest-tool { };
 
   scarab = callPackage ../tools/games/scarab { };

```
