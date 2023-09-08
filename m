From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] makemkv: enable parallel building
Date: Fri, 08 Sep 2023 22:42:28 +0000
Message-ID: <254117.patch.36a51e27cbcb@nixpkgs.nixlore.dev>
In-Reply-To: <254117@nixpkgs.nixlore.dev>
References: <254117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254117/commits/36a51e27cbcbd8c77ccf67cb79c738e391d0e9ad
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reduces build time 2m50s → 1m50s with my hardware.
---
 pkgs/applications/video/makemkv/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/video/makemkv/default.nix b/pkgs/applications/video/makemkv/default.nix
index 77b2bd7b6306..3305c9c84aa6 100644
--- a/pkgs/applications/video/makemkv/default.nix
+++ b/pkgs/applications/video/makemkv/default.nix
@@ -41,6 +41,8 @@ in mkDerivation {
 
   patches = [ ./r13y.patch ];
 
+  enableParallelBuilding = true;
+
   nativeBuildInputs = [ autoPatchelfHook pkg-config ];
 
   buildInputs = [ ffmpeg openssl qtbase zlib ];
