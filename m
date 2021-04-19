From: "seb314" <sebastian.bachem@tum.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] add runHook {pre,post}Install
Date: Mon, 19 Apr 2021 20:26:31 +0000
Message-ID: <119895.patch.be82630b6c6a@nixpkgs.nixlore.dev>
In-Reply-To: <119895@nixpkgs.nixlore.dev>
References: <119895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119895/commits/be82630b6c6a9cc016fd82ed10b6ba80c19e84eb
X-GitHub-Login: seb314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(suggested by r-rmcgibbo)
---
 .../instant-messengers/matrix-commander/default.nix           | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/matrix-commander/default.nix b/pkgs/applications/networking/instant-messengers/matrix-commander/default.nix
index 96877594a8b6..0050714db8b6 100644
--- a/pkgs/applications/networking/instant-messengers/matrix-commander/default.nix
+++ b/pkgs/applications/networking/instant-messengers/matrix-commander/default.nix
@@ -23,9 +23,13 @@ stdenv.mkDerivation {
     ]))];
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/bin
     cp $src/matrix-commander.py $out/bin/matrix-commander
     chmod +x $out/bin/matrix-commander
+
+    runHook postInstall
   '';
 
   meta = with lib; {
