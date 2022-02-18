From: "Angus Trau" <me@angus.ws>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] orca-c: patch dependency resolution on darwin
Date: Fri, 18 Feb 2022 12:24:29 +0000
Message-ID: <160612.patch.850dc18dbebb@nixpkgs.nixlore.dev>
In-Reply-To: <160612@nixpkgs.nixlore.dev>
References: <160612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160612/commits/850dc18dbebb9d592155638514e557fd46fc9a1f
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/orca-c/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/audio/orca-c/default.nix b/pkgs/applications/audio/orca-c/default.nix
index 420055884b45..3b66ee22b36b 100644
--- a/pkgs/applications/audio/orca-c/default.nix
+++ b/pkgs/applications/audio/orca-c/default.nix
@@ -13,6 +13,8 @@ stdenv.mkDerivation {
 
   postPatch = ''
     patchShebangs tool
+    sed -i 's@ncurses_dir=.*@ncurses_dir="${ncurses}"@' tool
+    sed -i 's@portmidi_dir=.*@portmidi_dir="${portmidi}"@' tool
   '';
 
   installPhase = ''
