From: "Bryn Edwards" <brynedwards@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] logseq: add NIXOS_OZONE_WL check
Date: Wed, 30 Nov 2022 23:26:21 +0000
Message-ID: <203828.patch.ffbea7a3d963@nixpkgs.nixlore.dev>
In-Reply-To: <203828@nixpkgs.nixlore.dev>
References: <203828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203828/commits/ffbea7a3d96351e7af4f3fa6e0896659b3de5c46
X-GitHub-Login: brynedwards
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/logseq/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/logseq/default.nix b/pkgs/applications/misc/logseq/default.nix
index bb879bce1572..d9b0ccc9c34e 100644
--- a/pkgs/applications/misc/logseq/default.nix
+++ b/pkgs/applications/misc/logseq/default.nix
@@ -44,7 +44,8 @@ stdenv.mkDerivation rec {
     # set the env "LOCAL_GIT_DIRECTORY" for dugite so that we can use the git in nixpkgs
     makeWrapper ${electron}/bin/electron $out/bin/${pname} \
       --set "LOCAL_GIT_DIRECTORY" ${git} \
-      --add-flags $out/share/${pname}/resources/app
+      --add-flags $out/share/${pname}/resources/app \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}"
   '';
 
   passthru.updateScript = ./update.sh;
