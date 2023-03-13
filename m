From: "Mathieu Rene" <mathieu.rene@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yuzu-early-access: remove -Werror to work around deprecated functions in depdendent libraries
Date: Mon, 13 Mar 2023 02:04:38 +0000
Message-ID: <220931.patch.31676758a77b@nixpkgs.nixlore.dev>
In-Reply-To: <220931@nixpkgs.nixlore.dev>
References: <220931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220931/commits/31676758a77be96f8fb9806a989b26c78fff39ff
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/yuzu/generic.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/emulators/yuzu/generic.nix b/pkgs/applications/emulators/yuzu/generic.nix
index 3b6b73f6f8fa..9b9881ad7294 100644
--- a/pkgs/applications/emulators/yuzu/generic.nix
+++ b/pkgs/applications/emulators/yuzu/generic.nix
@@ -87,6 +87,11 @@ stdenv.mkDerivation rec {
   # making the build fail, as that path does not exist
   dontFixCmake = true;
 
+  # -Werror causes build failures for deprecation warnings introduced by transitive dependency updates
+  postPatch = ''
+    sed -i '/-Werror/d' src/common/CMakeLists.txt
+  '';
+
   cmakeFlags = [
     "-DYUZU_USE_BUNDLED_QT=OFF"
     "-DYUZU_USE_BUNDLED_FFMPEG=OFF"
