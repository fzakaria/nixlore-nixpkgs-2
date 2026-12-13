From: "Jinyeong Maeng" <maeng@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pianoteq: copy LV2 binaries to /lib/lv2
Date: Sun, 13 Dec 2026 17:57:26 +0000
Message-ID: <601952.patch.e9b02aa25683@nixpkgs.nixlore.dev>
In-Reply-To: <601952@nixpkgs.nixlore.dev>
References: <601952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601952/commits/e9b02aa2568388e9ed7e16bf68b286fcccdd81c0
X-GitHub-Login: maeng22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/pianoteq/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/audio/pianoteq/default.nix b/pkgs/applications/audio/pianoteq/default.nix
index ff3d99459048..c459636708d3 100644
--- a/pkgs/applications/audio/pianoteq/default.nix
+++ b/pkgs/applications/audio/pianoteq/default.nix
@@ -92,7 +92,9 @@ let
 
       installPhase = ''
         runHook preInstall
+        mkdir -p $out/lib/lv2
         mkdir -p $out/bin
+        cp -r -t $out/lib/lv2 ${builtins.concatStringsSep " " (map (dir: "Pianoteq*/${dir}/*.lv2") archdirs)}
         mv -t $out/bin ${builtins.concatStringsSep " " (map (dir: "Pianoteq*/${dir}/*") archdirs)}
         install -Dm644 ${./pianoteq.svg} $out/share/icons/hicolor/scalable/apps/pianoteq.svg
         for size in 16 22 32 48 64 128 256; do
