From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Sat, 21 Jan 2023 07:47:19 +0000
Message-ID: <211888.patch.01dec0c6cb6f@nixpkgs.nixlore.dev>
In-Reply-To: <211888@nixpkgs.nixlore.dev>
References: <211888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211888/commits/01dec0c6cb6f4e2737a680d7d2b6e92f216dd5e5
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/ivpn/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/ivpn/default.nix b/pkgs/tools/networking/ivpn/default.nix
index e57fdd539f75..7a475478a16d 100644
--- a/pkgs/tools/networking/ivpn/default.nix
+++ b/pkgs/tools/networking/ivpn/default.nix
@@ -7,19 +7,25 @@
 builtins.mapAttrs (pname: attrs: buildGoModule (attrs // rec {
   inherit pname;
   version = "3.10.0";
+
   src = fetchFromGitHub {
     owner = "ivpn";
     repo = "desktop-app";
     rev = "v${version}";
     hash = "sha256-oX1PWIBPDcvBTxstEiN2WosiVUNXJoloppkpcABSi7Y=";
   };
+
   ldflags = [
     "-s"
     "-w"
     "-X github.com/ivpn/desktop-app/daemon/version._version=${version}"
     "-X github.com/ivpn/desktop-app/daemon/version._time=1970-01-01"
   ];
-  postInstall = "mv $out/bin/{${attrs.modRoot},${pname}}";
+
+  postInstall = ''
+    mv $out/bin/{${attrs.modRoot},${pname}}
+  '';
+
   meta = with lib; {
     description = "Official IVPN Desktop app";
     homepage = "https://www.ivpn.net/apps";
@@ -35,6 +41,6 @@ builtins.mapAttrs (pname: attrs: buildGoModule (attrs // rec {
   ivpn-service = {
     modRoot = "daemon";
     vendorHash = "sha256-9Rk6ruMpyWtQe+90kw4F8OLq7/JcDSrG6ufkfcrS4W8=";
-    buildInputs = [wirelesstools];
+    buildInputs = [ wirelesstools ];
   };
 }
