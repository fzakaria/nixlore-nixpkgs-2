From: "S. Nordin Abouzahra" <NordinAbouzahra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sndio: install systemd service
Date: Mon, 21 Mar 2022 00:42:46 +0000
Message-ID: <165040.patch.e3c0eb7171a8@nixpkgs.nixlore.dev>
In-Reply-To: <165040@nixpkgs.nixlore.dev>
References: <165040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165040/commits/e3c0eb7171a840ec64a934b0da082fbaabc6dc6b
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/sndio/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/misc/sndio/default.nix b/pkgs/misc/sndio/default.nix
index 474e59c590a5..786c3c3a40a4 100644
--- a/pkgs/misc/sndio/default.nix
+++ b/pkgs/misc/sndio/default.nix
@@ -12,6 +12,10 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames;
   buildInputs = lib.optional stdenv.hostPlatform.isLinux alsa-lib;
 
+  postInstall = ''
+    install -Dm644 contrib/sndiod.service $out/lib/systemd/system/sndiod.service
+  '';
+
   enableParallelBuilding = true;
 
   meta = with lib; {
