From: "Jordi Masip" <masipcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/36] Update pkgs/applications/misc/squeekboard/default.nix
Date: Sun, 24 May 2020 10:51:59 +0000
Message-ID: <88767.patch.6f5238c64593@nixpkgs.nixlore.dev>
In-Reply-To: <88767@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767/commits/6f5238c64593242da5c88bf907fb0bcda7a46ea3
X-GitHub-Login: masipcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jan Tojnar <jtojnar@gmail.com>
---
 pkgs/applications/misc/squeekboard/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/squeekboard/default.nix b/pkgs/applications/misc/squeekboard/default.nix
index e5fc8b46cc4d..97f0ccbf4250 100644
--- a/pkgs/applications/misc/squeekboard/default.nix
+++ b/pkgs/applications/misc/squeekboard/default.nix
@@ -76,6 +76,7 @@ rustPlatform.buildRustPackage rec {
   installPhase = null;
 
   postFixup = ''
+    # Substitute the placeholder created by desktop-in.patch
     substituteInPlace "$out/share/applications/sm.puri.Squeekboard.desktop" \
         --replace "@bindir@" "$out/bin"
   '';
