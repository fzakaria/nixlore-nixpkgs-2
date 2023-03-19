From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] session-desktop: mark meta.sourceProvenance
Date: Sun, 19 Mar 2023 23:27:59 +0000
Message-ID: <222104.patch.f9c0fd135e30@nixpkgs.nixlore.dev>
In-Reply-To: <222104@nixpkgs.nixlore.dev>
References: <222104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222104/commits/f9c0fd135e30e1a3e06c7e6624498aded9be7641
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This expression downloads binaries but lacks a
`meta.sourceProvenance` for that.
---
 .../networking/instant-messengers/session-desktop/default.nix    | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/instant-messengers/session-desktop/default.nix b/pkgs/applications/networking/instant-messengers/session-desktop/default.nix
index bb7c49c3106a..3cf6b2e1c433 100644
--- a/pkgs/applications/networking/instant-messengers/session-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/session-desktop/default.nix
@@ -61,5 +61,6 @@ stdenvNoCC.mkDerivation {
     license = licenses.gpl3Only;
     maintainers = with maintainers; [ alexnortung ];
     platforms = [ "x86_64-linux" ];
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
   };
 }
