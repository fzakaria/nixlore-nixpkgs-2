From: "Karun Sandhu" <karun@sndh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] planify: add auto update script
Date: Sun, 13 Dec 2026 15:36:39 +0000
Message-ID: <601898.patch.cfd2e7057e96@nixpkgs.nixlore.dev>
In-Reply-To: <601898@nixpkgs.nixlore.dev>
References: <601898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601898/commits/cfd2e7057e96e54deebf3db78900ddb622e03b75
X-GitHub-Login: MrSom3body
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/planify/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pl/planify/package.nix b/pkgs/by-name/pl/planify/package.nix
index 5dc3280ec339..4f79ed69e3dd 100644
--- a/pkgs/by-name/pl/planify/package.nix
+++ b/pkgs/by-name/pl/planify/package.nix
@@ -25,6 +25,7 @@
   libspelling,
   sqlite,
   icu,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -75,6 +76,8 @@ stdenv.mkDerivation (finalAttrs: {
     icu
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Task manager with Todoist support designed for GNU/Linux";
     homepage = "https://github.com/alainm23/planify";
