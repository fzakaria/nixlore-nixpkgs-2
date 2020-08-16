From: "nyanloutre" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] vr-video-player: init at 2020.07.28
Date: Sun, 16 Aug 2020 22:54:56 +0000
Message-ID: <95627.patch.5243ea10fe5b@nixpkgs.nixlore.dev>
In-Reply-To: <95627@nixpkgs.nixlore.dev>
References: <95627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95627/commits/5243ea10fe5b9b0e165ee1358546cf94d3abc9f3
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/vr-video-player/default.nix         | 50 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/applications/video/vr-video-player/default.nix

diff --git a/pkgs/applications/video/vr-video-player/default.nix b/pkgs/applications/video/vr-video-player/default.nix
new file mode 100644
index 000000000000..fd8d97519448
--- /dev/null
+++ b/pkgs/applications/video/vr-video-player/default.nix
@@ -0,0 +1,50 @@
+{ stdenv, fetchgit, pkg-config, gcc, glm, glew, SDL2, x11, xorg, openvr
+, makeWrapper, steam-run }:
+
+stdenv.mkDerivation rec {
+  pname = "vr-video-player";
+  version = "2020.07.28";
+
+  src = fetchgit {
+    url = "https://git.dec05eba.com/vr-video-player";
+    rev = "9f104ba2f9ab2f05cc2d296cb1abbfd1011c6b25";
+    sha256 = "0ayhp1sxpjd94xzzl1m1nz410al5j3hxkyzz4zcgccqnfwjbdqy0";
+  };
+
+  buildInputs = [
+    gcc
+    pkg-config
+    glm
+    glew
+    SDL2
+    x11
+    xorg.libXcomposite
+    xorg.libXfixes
+    openvr
+  ];
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  buildPhase = ''
+    substituteInPlace src/main.cpp \
+      --replace "config/hellovr_actions.json" "$out/config/hellovr_actions.json"
+    ./build.sh
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp vr-video-player $out/bin/.vr-video-player
+    cp -ar config $out
+    makeWrapper ${steam-run}/bin/steam-run $out/bin/vr-video-player \
+      --add-flags $out/bin/.vr-video-player
+
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A virtual reality video player for Linux running X11";
+    license = licenses.bsd3;
+    homepage = "https://git.dec05eba.com/vr-video-player";
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ nyanloutre ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f6ce15eae4f9..ccfe38cd0292 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29921,6 +29921,8 @@ with pkgs;
     autoreconfHook = buildPackages.autoreconfHook269;
   };
 
+  vr-video-player = callPackage ../applications/video/vr-video-player { };
+
   vscode = callPackage ../applications/editors/vscode/vscode.nix { };
   vscode-fhs = vscode.fhs;
   vscode-fhsWithPackages = vscode.fhsWithPackages;
