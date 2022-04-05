From: "ckie" <git-525ff67@ckie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] logiops: remove reference to broken reload mechanism
Date: Tue, 05 Apr 2022 19:05:00 +0000
Message-ID: <167388.patch.46d9cbe3b9b8@nixpkgs.nixlore.dev>
In-Reply-To: <167388@nixpkgs.nixlore.dev>
References: <167388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167388/commits/46d9cbe3b9b8904107d6ca79b0045902d14e4335
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/drivers/logiops/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/misc/drivers/logiops/default.nix b/pkgs/misc/drivers/logiops/default.nix
index 71283a406214..8cd5cfa85a40 100644
--- a/pkgs/misc/drivers/logiops/default.nix
+++ b/pkgs/misc/drivers/logiops/default.nix
@@ -16,6 +16,11 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ cmake pkg-config ];
   buildInputs = [ udev libevdev libconfig ];
 
+  postInstall = ''
+    # Remove when upstream fixes their reload mechanism (added on v0.2.3)
+    sed -ie '/^ExecReload/d' $out/lib/systemd/system/logid.service
+  '';
+
   meta = with lib; {
     description = "Unofficial userspace driver for HID++ Logitech devices";
     homepage = "https://github.com/PixlOne/logiops";
