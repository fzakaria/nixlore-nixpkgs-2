From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-font: avoid .gitignore and .gitattributes in output
Date: Sun, 30 Oct 2022 22:14:38 +0000
Message-ID: <198725.patch.673060b398af@nixpkgs.nixlore.dev>
In-Reply-To: <198725@nixpkgs.nixlore.dev>
References: <198725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198725/commits/673060b398af4213bbb8ac7edcf0a0e5f8c27b27
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These were previously left over in $out, as they weren't matched by
`$out/*`.

(cherry picked from commit 81f7902be45055c9272b606e4ddb532cb0ef3420)
---
 pkgs/data/fonts/go-font/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/fonts/go-font/default.nix b/pkgs/data/fonts/go-font/default.nix
index 91ecfd291001..02e90ff1c408 100644
--- a/pkgs/data/fonts/go-font/default.nix
+++ b/pkgs/data/fonts/go-font/default.nix
@@ -8,14 +8,16 @@ in (fetchgit {
   rev = "41969df76e82aeec85fa3821b1e24955ea993001";
 
   postFetch = ''
-    mv $out/* .
+    mv $out source
+    cd source
+
     mkdir -p $out/share/fonts/truetype
     mkdir -p $out/share/doc/go-font
     cp font/gofont/ttfs/* $out/share/fonts/truetype
     mv $out/share/fonts/truetype/README $out/share/doc/go-font/LICENSE
   '';
 
-  sha256 = "dteUL/4ZUq3ybL6HaLYqu2Tslx3q8VvELIY3tVC+ODo=";
+  sha256 = "175jwq16qjnd2k923n9gcbjizchy7yv4n41dm691sjwrhbl0b13x";
 }) // {
   meta = with lib; {
     homepage = "https://blog.golang.org/go-fonts";
