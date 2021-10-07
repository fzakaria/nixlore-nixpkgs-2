From: "Tom McLaughlin" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Add missing postBuild
Date: Thu, 07 Oct 2021 09:24:35 +0000
Message-ID: <140847.patch.39818a0c2cb5@nixpkgs.nixlore.dev>
In-Reply-To: <140847@nixpkgs.nixlore.dev>
References: <140847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140847/commits/39818a0c2cb5cafdc25d6e514f8703af186801e8
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/time-ghc-modules/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/time-ghc-modules/default.nix b/pkgs/development/tools/time-ghc-modules/default.nix
index 0c595daf2248..e57495b8fb1c 100644
--- a/pkgs/development/tools/time-ghc-modules/default.nix
+++ b/pkgs/development/tools/time-ghc-modules/default.nix
@@ -30,6 +30,8 @@ stdenv.mkDerivation rec {
     wrapProgram $out/bin/time-ghc-modules --prefix PATH : ${lib.makeBinPath [ sqlite python3 coreutils findutils gnused ]} \
                                           --set PROCESS_SCRIPT $out/lib/process \
                                           --set HTML_FILE $out/lib/index.html
+
+    runHook postBuild
   '';
 
   installPhase = ''
