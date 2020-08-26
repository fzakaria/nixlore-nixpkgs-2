From: "Kevin Cox" <kevincox@kevincox.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] phodav: Expose udev rules.
Date: Wed, 26 Aug 2020 01:22:07 +0000
Message-ID: <96325.patch.3669c3315b87@nixpkgs.nixlore.dev>
In-Reply-To: <96325@nixpkgs.nixlore.dev>
References: <96325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96325/commits/3669c3315b87c83ba5f6f470db1e976b3c67526d
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/phodav/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/phodav/default.nix b/pkgs/tools/networking/phodav/default.nix
index c6b479dd2507..690a4397c727 100644
--- a/pkgs/tools/networking/phodav/default.nix
+++ b/pkgs/tools/networking/phodav/default.nix
@@ -21,7 +21,13 @@ in stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ libsoup pkgconfig meson ninja ];
 
-  outputs = [ "out" "dev" "lib" ];
+  outputs = [ "out" "dev" "lib" "udev" ];
+
+  # We need to do this pre-configure otherwise the data/ folder disappears.
+  preConfigurePhases = ["udevInstallPhase"];
+  udevInstallPhase = ''
+    install -vDt $udev/lib/udev/rules.d/ data/*-spice-webdavd.rules
+  '';
 
   meta = with stdenv.lib; {
     description = "WebDav server implementation and library using libsoup";
