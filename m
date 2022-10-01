From: "Curtis John" <crutonjohn@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] Update pkgs/applications/networking/cluster/kns/default.nix
Date: Sat, 01 Oct 2022 22:48:11 +0000
Message-ID: <193995.patch.161f8ce65708@nixpkgs.nixlore.dev>
In-Reply-To: <193995@nixpkgs.nixlore.dev>
References: <193995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193995/commits/161f8ce6570828afe38fab62ba771be9699e8052
X-GitHub-Login: crutonjohn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Manuel Mendez <708570+mmlb@users.noreply.github.com>
---
 pkgs/applications/networking/cluster/kns/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/kns/default.nix b/pkgs/applications/networking/cluster/kns/default.nix
index 5643e4414cf9..0f1da6d96ec5 100644
--- a/pkgs/applications/networking/cluster/kns/default.nix
+++ b/pkgs/applications/networking/cluster/kns/default.nix
@@ -16,7 +16,8 @@ stdenvNoCC.mkDerivation rec {
   installPhase = ''
     runHook preInstall
 
-    install -m755 ./bin/kns -D $out/bin/kns
+    substituteInPlace bin/kns bin/ktx --replace fzf ${fzf}/bin/fzf --replace kubectl ${kubectl}/bin/kubectl
+    install -D -m755 -t $out/bin bin/kns bin/ktx
 
     runHook postInstall
   '';
