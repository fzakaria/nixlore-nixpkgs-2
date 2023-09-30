From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] roam-research: add reason why patchelf is not used
Date: Sat, 30 Sep 2023 17:35:16 +0000
Message-ID: <258236.patch.e1004162a9a5@nixpkgs.nixlore.dev>
In-Reply-To: <258236@nixpkgs.nixlore.dev>
References: <258236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258236/commits/e1004162a9a51711afa65ce9a8a728a015b04600
X-GitHub-Login: jakuzure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/roam-research/linux.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/office/roam-research/linux.nix b/pkgs/applications/office/roam-research/linux.nix
index 646ec762b2d5..5873bcfdd190 100644
--- a/pkgs/applications/office/roam-research/linux.nix
+++ b/pkgs/applications/office/roam-research/linux.nix
@@ -59,7 +59,9 @@ in stdenv.mkDerivation rec {
       --replace "/opt/Roam Research/roam-research" "roam-research"
   '';
 
+  # autoPatchelfHook/patchelf are not used because they cause the binary to coredump.
   dontPatchELF = true;
+
   meta = with lib; {
     description = "A note-taking tool for networked thought";
     homepage = "https://roamresearch.com/";
