From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kodi-cli: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 21:54:51 +0000
Message-ID: <602065.patch.133541fc5c5d@nixpkgs.nixlore.dev>
In-Reply-To: <602065@nixpkgs.nixlore.dev>
References: <602065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602065/commits/133541fc5c5d64ccd3116104ec83d51b1d44cabc
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kodi-cli/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ko/kodi-cli/package.nix b/pkgs/by-name/ko/kodi-cli/package.nix
index 9d10ae26d54e..9f9eef681de1 100644
--- a/pkgs/by-name/ko/kodi-cli/package.nix
+++ b/pkgs/by-name/ko/kodi-cli/package.nix
@@ -5,6 +5,7 @@
   makeWrapper,
   curl,
   bash,
+  bashNonInteractive,
   jq,
   yt-dlp,
   zenity,
@@ -21,7 +22,12 @@ stdenv.mkDerivation rec {
     sha256 = "0f9wdq2fg8hlpk3qbjfkb3imprxkvdrhxfkcvr3dwfma0j2yfwam";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ makeWrapper ];
+  # Shebangs of kodi-cli and playlist_to_kodi
+  buildInputs = [ bashNonInteractive ];
 
   installPhase = ''
     mkdir -p $out/bin
