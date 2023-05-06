From: "Brendan Tobolaski" <brendan@tobolaski.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] logseq: Add libstdc++ to the wrapper
Date: Sat, 06 May 2023 01:12:25 +0000
Message-ID: <230234.patch.19bb652ec2dc@nixpkgs.nixlore.dev>
In-Reply-To: <230234@nixpkgs.nixlore.dev>
References: <230234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230234/commits/19bb652ec2dcbc66efd74e6cefc11e1b56a4cb33
X-GitHub-Login: btobolaski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When launching logseq, it outputs Error: libstdc++.so.6: cannot open
shared object file but, continues operatiing. This makes the log message
disappear but does not seem to change its ability to function.
---
 pkgs/applications/misc/logseq/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/logseq/default.nix b/pkgs/applications/misc/logseq/default.nix
index fbcf4c97b479..a0f908e8437c 100644
--- a/pkgs/applications/misc/logseq/default.nix
+++ b/pkgs/applications/misc/logseq/default.nix
@@ -56,7 +56,8 @@ stdenv.mkDerivation rec {
     makeWrapper ${electron}/bin/electron $out/bin/${pname} \
       --set "LOCAL_GIT_DIRECTORY" ${git} \
       --add-flags $out/share/${pname}/resources/app \
-      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}"
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}" \
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ stdenv.cc.cc.lib ]}"
   '';
 
   passthru.updateScript = nix-update-script { };
