From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] boinc: copy systemd service file to output
Date: Mon, 06 Dec 2021 22:56:20 +0000
Message-ID: <149151.patch.ca87168c6e85@nixpkgs.nixlore.dev>
In-Reply-To: <149151@nixpkgs.nixlore.dev>
References: <149151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149151/commits/ca87168c6e856d771695ecc7c991b3d0132a18f2
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/misc/boinc/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/science/misc/boinc/default.nix b/pkgs/applications/science/misc/boinc/default.nix
index ecaad3ea05cf..05304ef6a9e2 100644
--- a/pkgs/applications/science/misc/boinc/default.nix
+++ b/pkgs/applications/science/misc/boinc/default.nix
@@ -37,6 +37,10 @@ stdenv.mkDerivation rec {
 
   configureFlags = [ "--disable-server" ];
 
+  postInstall = ''
+    install --mode=444 -D 'client/scripts/boinc-client.service' "$out/etc/systemd/system/boinc.service"
+  '';
+
   meta = with lib; {
     description = "Free software for distributed and grid computing";
     homepage = "https://boinc.berkeley.edu/";
