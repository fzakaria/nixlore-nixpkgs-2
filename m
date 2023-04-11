From: "Florian Paul Schmidt" <mista.tapas@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lilv: use full output path when loading shared library
Date: Tue, 11 Apr 2023 09:03:15 +0000
Message-ID: <225715.patch.a781f925136b@nixpkgs.nixlore.dev>
In-Reply-To: <225715@nixpkgs.nixlore.dev>
References: <225715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225715/commits/a781f925136b14fe987e22d6b108cb5a45bbb4af
X-GitHub-Login: fps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/audio/lilv/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/audio/lilv/default.nix b/pkgs/development/libraries/audio/lilv/default.nix
index 14b0d4c5e46f..a726765197e6 100644
--- a/pkgs/development/libraries/audio/lilv/default.nix
+++ b/pkgs/development/libraries/audio/lilv/default.nix
@@ -22,6 +22,10 @@ stdenv.mkDerivation rec {
   propagatedBuildInputs = [ lv2 ];
   dontAddWafCrossFlags = true;
 
+  preInstall = ''
+    substituteInPlace bindings/python/lilv.py --replace liblilv-0 "$out"/lib/liblilv-0
+  '';
+
   passthru.tests = {
     inherit pipewire;
   };
