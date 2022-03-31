From: "Michael Hoang" <enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] warpd: init at 1.0.2-beta
Date: Thu, 31 Mar 2022 15:38:25 +0000
Message-ID: <166584.patch.d92e6a5be5b6@nixpkgs.nixlore.dev>
In-Reply-To: <166584@nixpkgs.nixlore.dev>
References: <166584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166584/commits/d92e6a5be5b6d58c34045ea5d9c697cbacc78bd1
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../accessibility/warpd/default.nix           | 28 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/applications/accessibility/warpd/default.nix

diff --git a/pkgs/applications/accessibility/warpd/default.nix b/pkgs/applications/accessibility/warpd/default.nix
new file mode 100644
index 000000000000..a0f9b0ccbbd3
--- /dev/null
+++ b/pkgs/applications/accessibility/warpd/default.nix
@@ -0,0 +1,28 @@
+{ lib, stdenv, fetchFromGitHub, xorg }:
+
+stdenv.mkDerivation rec {
+  pname = "warpd";
+  version = "1.0.2-beta";
+
+  src = fetchFromGitHub {
+    owner = "rvaiya";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-voZCUaz8RulfYfY/2W4eEHb6Dt+nsk2KxESwtafG728=";
+  };
+
+  nativeBuildInputs = [
+    xorg.libX11 xorg.libXtst xorg.libXi xorg.libXext.dev xorg.libXft
+  ];
+
+  installPhase = ''
+    install -Dm755 bin/warpd $out/bin/warpd
+  '';
+
+  meta = {
+    description = "A modal keyboard-driven virtual pointer for X11.";
+    homepage = "https://github.com/rvaiya/warpd";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ Enzime ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 08479d754a1c..46b33dae7c3a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30088,6 +30088,8 @@ with pkgs;
     imlib2 = imlib2-nox;
   };
 
+  warpd = callPackage ../applications/accessibility/warpd { };
+
   watson = callPackage ../applications/office/watson { };
 
   wapiti = callPackage ../tools/security/wapiti { };
