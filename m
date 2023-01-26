From: "cidkidnix" <cidkidnix@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add DirectX-Headers
Date: Thu, 26 Jan 2023 20:22:11 +0000
Message-ID: <212831.patch.2d4f67b6b674@nixpkgs.nixlore.dev>
In-Reply-To: <212831@nixpkgs.nixlore.dev>
References: <212831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212831/commits/2d4f67b6b674a80ee16f5a2354cd87fe93a5bfa8
X-GitHub-Login: cidkidnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/directx-headers/default.nix         | 22 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/os-specific/linux/directx-headers/default.nix

diff --git a/pkgs/os-specific/linux/directx-headers/default.nix b/pkgs/os-specific/linux/directx-headers/default.nix
new file mode 100644
index 000000000000..48005869e618
--- /dev/null
+++ b/pkgs/os-specific/linux/directx-headers/default.nix
@@ -0,0 +1,22 @@
+{ stdenv, lib, fetchFromGitHub, meson, ninja }:
+stdenv.mkDerivation rec {
+  name = "DirectX-Headers";
+  version = "1.608.2";
+  src = fetchFromGitHub {
+    owner = "microsoft";
+    repo = "DirectX-Headers";
+    rev = "v${version}";
+    sha256 = "sha256-F0riTDJpydqe4yhE9GKSSvnRI0Sl3oY2sOP+H/vDHG0=";
+  };
+  nativeBuildInputs = [ meson ninja ];
+  mesonFlags = [
+    "-Dbuild-test=false"
+  ];
+  meta = with lib; {
+    maintainers = [ maintainers.cidkidnix ];
+    license = [ licenses.mit ];
+    platforms = [ "i686-linux" "x86_64-linux" ];
+    description = "Official DirectX-Headers from microsoft for DX12";
+    homepage = "https://github.com/microsoft/DirectX-Headers";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b69a3da3c3e0..8c10ea7cb52f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -635,6 +635,8 @@ with pkgs;
 
   dotfiles = callPackage ../applications/misc/dotfiles { };
 
+  directx-headers = callPackage ../os-specific/linux/directx-headers { };
+
   # Dotnet
 
   dotnetCorePackages = recurseIntoAttrs (callPackage ../development/compilers/dotnet {});
