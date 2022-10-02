From: "brendanreis" <brendanreis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] exact-audio-copy: correct symlinkJoin params
Date: Sun, 02 Oct 2022 02:25:43 +0000
Message-ID: <194019.patch.c84f0b30b845@nixpkgs.nixlore.dev>
In-Reply-To: <194019@nixpkgs.nixlore.dev>
References: <194019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194019/commits/c84f0b30b84577b5a6aa5341d2cd9175f1ad60c3
X-GitHub-Login: brendanreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/exact-audio-copy/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/exact-audio-copy/default.nix b/pkgs/applications/audio/exact-audio-copy/default.nix
index 0dcbf6a15143..bd5e55bc2106 100644
--- a/pkgs/applications/audio/exact-audio-copy/default.nix
+++ b/pkgs/applications/audio/exact-audio-copy/default.nix
@@ -71,9 +71,7 @@ let
   };
 in
 symlinkJoin {
-  inherit pname;
-  name = pname;
-  inherit version;
+  name = "${pname}-${version}";
 
   paths = [ wrapper desktopItem ];
 
