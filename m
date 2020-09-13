From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nvidia-x11: minor refactor to use inherit
Date: Sun, 13 Sep 2020 04:40:02 +0000
Message-ID: <97882.patch.a68646814b5e@nixpkgs.nixlore.dev>
In-Reply-To: <97882@nixpkgs.nixlore.dev>
References: <97882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97882/commits/a68646814b5e25e8c47753ca90fd14a4c370c985
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nvidia-x11/generic.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
index 9ab36a9e84ed..8a9e340a20a2 100644
--- a/pkgs/os-specific/linux/nvidia-x11/generic.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/generic.nix
@@ -92,8 +92,7 @@ let
         withGtk3 = !preferGtk2;
       };
       persistenced = mapNullable (hash: callPackage (import ./persistenced.nix self hash) { }) persistencedSha256;
-      persistencedVersion = persistencedVersion;
-      settingsVersion = settingsVersion;
+      inherit persistencedVersion settingsVersion;
     };
 
     meta = with stdenv.lib; {
