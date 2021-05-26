From: "Tobias Bergkvist" <tobias@bergkv.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/49] Switch from buildInputs to nativeBuildInpuits in makeGoldenTest
Date: Wed, 26 May 2021 23:50:34 +0000
Message-ID: <124556.patch.a95a7a22be0c@nixpkgs.nixlore.dev>
In-Reply-To: <124556@nixpkgs.nixlore.dev>
References: <124556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124556/commits/a95a7a22be0c0768df613c4c74981374259665d6
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/make-binary-wrapper/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/test/make-binary-wrapper/default.nix b/pkgs/test/make-binary-wrapper/default.nix
index c30d430d3aba..72e7fb094a48 100644
--- a/pkgs/test/make-binary-wrapper/default.nix
+++ b/pkgs/test/make-binary-wrapper/default.nix
@@ -5,7 +5,7 @@ let
     name = name;
     dontUnpack = true;
     strictDeps = true;
-    buildInputs = [ makeBinaryWrapper ];
+    nativeBuildInputs = [ makeBinaryWrapper ];
     phases = [ "installPhase" ];
     installPhase = ''
       source ${./golden-test-utils.sh}
