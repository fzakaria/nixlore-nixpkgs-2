From: "Nikola Knezevic" <nikola.knezevic@imc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] espanso: set platform to linux only
Date: Mon, 21 Feb 2022 09:17:32 +0000
Message-ID: <161197.patch.257427dca5b4@nixpkgs.nixlore.dev>
In-Reply-To: <161197@nixpkgs.nixlore.dev>
References: <161197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161197/commits/257427dca5b443c8ccd3ac63891fb29f5f14181d
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current build is linux only, so enforce that via meta. This avoids a
weird error message that one of the dependencies is not supported on
darwin, for example.
---
 pkgs/applications/office/espanso/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/office/espanso/default.nix b/pkgs/applications/office/espanso/default.nix
index adeb087ae8be..e4b46c5bc2dd 100644
--- a/pkgs/applications/office/espanso/default.nix
+++ b/pkgs/applications/office/espanso/default.nix
@@ -55,6 +55,7 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://espanso.org";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ kimat ];
+    platforms = platforms.linux;
 
     longDescription = ''
       Espanso detects when you type a keyword and replaces it while you're typing.
