From: "riceicetea" <104317939+riceicetea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update with changes from SuperSandro2000's review
Date: Fri, 19 Aug 2022 19:57:46 +0000
Message-ID: <187494.patch.dec98445de05@nixpkgs.nixlore.dev>
In-Reply-To: <187494@nixpkgs.nixlore.dev>
References: <187494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187494/commits/dec98445de051d3cfd13da67c0865e2db2c0366d
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/wofi-emoji/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/wofi-emoji/default.nix b/pkgs/applications/misc/wofi-emoji/default.nix
index 3266695e0b11..8b7622d250c4 100644
--- a/pkgs/applications/misc/wofi-emoji/default.nix
+++ b/pkgs/applications/misc/wofi-emoji/default.nix
@@ -16,13 +16,13 @@ stdenv.mkDerivation rec {
     sha256 = "1wq276bhf9x24ds13b2dwa69cjnr207p6977hr4bsnczryg609rh";
   };
 
-  buildInputs = [ wofi wtype wl-clipboard ];
   nativeBuildInputs = [ jq ];
+  buildInputs = [ wofi wtype wl-clipboard ];
 
   postPatch = ''
     substituteInPlace build.sh \
-      --replace 'curl https://raw.githubusercontent.com/muan/emojilib/v3.0.6/dist/emoji-en-US.json' 'cat emoji-en-US.json'
-  '';
+      --replace 'curl ${emojiJSON.url}' 'cat emoji-en-US.json'
+      '';
 
   buildPhase = ''
     runHook preBuild
