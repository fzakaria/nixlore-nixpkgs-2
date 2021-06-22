From: =?utf-8?q?Stanis=C5=82aw_Barzowski?= <stanislaw.barzowski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Fix
Date: Tue, 22 Jun 2021 13:15:44 +0000
Message-ID: <127799.patch.7cb61da031f8@nixpkgs.nixlore.dev>
In-Reply-To: <127799@nixpkgs.nixlore.dev>
References: <127799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127799/commits/7cb61da031f86188eccd007b2304885eb36a4eb3
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Lassulus <github@lassul.us>
(cherry picked from commit a22d1d02a20b2d1a883b058df2d2401f712794af)
---
 pkgs/applications/version-management/gitolite/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/gitolite/default.nix b/pkgs/applications/version-management/gitolite/default.nix
index eef60b4a5655..e9712a859d74 100644
--- a/pkgs/applications/version-management/gitolite/default.nix
+++ b/pkgs/applications/version-management/gitolite/default.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
 
   postFixup = ''
     wrapProgram $out/bin/gitolite-shell \
-      --prefix PATH : ${lib.makeBinPath [ git perl.withPackages (p: [ p.JSON ])]}
+      --prefix PATH : ${lib.makeBinPath [ git (perl.withPackages (p: [ p.JSON ])) ]}
   '';
 
   installPhase = ''
