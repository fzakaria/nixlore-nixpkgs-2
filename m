From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] nb: Run postInstall hook
Date: Wed, 27 Jan 2021 21:35:48 +0000
Message-ID: <110962.patch.255ed22d2f41@nixpkgs.nixlore.dev>
In-Reply-To: <110962@nixpkgs.nixlore.dev>
References: <110962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110962/commits/255ed22d2f4154f95793b30343030f5e3e65b070
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/nb/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/misc/nb/default.nix b/pkgs/applications/misc/nb/default.nix
index f617b1c3ffc7..b2670c8fe008 100644
--- a/pkgs/applications/misc/nb/default.nix
+++ b/pkgs/applications/misc/nb/default.nix
@@ -21,6 +21,8 @@ stdenv.mkDerivation rec {
     mkdir -p $out/bin/
     mv nb $out/bin/
     mv bin/bookmark $out/bin/
+    
+    runHook postInstall
   '';
 
   postInstall = ''
