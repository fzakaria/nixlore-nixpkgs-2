From: "Guillaume Maudoux" <layus.on@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mplus-outline-font: Add warning and fallback for deleted attribute
Date: Wed, 20 Apr 2022 10:15:17 +0000
Message-ID: <169420.patch.54ade0ced4ba@nixpkgs.nixlore.dev>
In-Reply-To: <169420@nixpkgs.nixlore.dev>
References: <169420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169420/commits/54ade0ced4ba14f44e9588b747d1a1b0e61183cd
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/mplus-outline-fonts/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/data/fonts/mplus-outline-fonts/default.nix b/pkgs/data/fonts/mplus-outline-fonts/default.nix
index d9cfadd5f088..010a7bd89865 100644
--- a/pkgs/data/fonts/mplus-outline-fonts/default.nix
+++ b/pkgs/data/fonts/mplus-outline-fonts/default.nix
@@ -1,7 +1,7 @@
 { lib, fetchzip, fetchFromGitHub }:
 
 let pname = "mplus-outline-fonts";
-in {
+in rec {
   osdnRelease = fetchzip {
     name = "${pname}-osdn";
     url = "mirror://osdn/mplus-fonts/62344/mplus-TESTFLIGHT-063a.tar.xz";
@@ -42,4 +42,6 @@ in {
       license = licenses.ofl;
     };
   };
+
+  __toString = _: builtins.trace "'mplus-outline-fonts' is deprecated. Please pick either the legacy 'mplus-outline-fonts.osdnRelease' or the reworked and backward-incompatible 'mplus-outline-fonts.githubRelease'." osdnRelease.outPath; # Added 2022-04-20
 }
