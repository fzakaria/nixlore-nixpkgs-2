From: "Mauricio Collares" <mauricio@collares.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linbox: disable fortify3 hardening
Date: Sun, 09 Jul 2023 11:18:54 +0000
Message-ID: <242460.patch.b90acfe048e3@nixpkgs.nixlore.dev>
In-Reply-To: <242460@nixpkgs.nixlore.dev>
References: <242460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242460/commits/b90acfe048e315851f6ded104fa9eab0d906ea4b
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/linbox/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/linbox/default.nix b/pkgs/development/libraries/linbox/default.nix
index 0f650e7474ff..e3419d78e22b 100644
--- a/pkgs/development/libraries/linbox/default.nix
+++ b/pkgs/development/libraries/linbox/default.nix
@@ -52,6 +52,8 @@ stdenv.mkDerivation rec {
     "--enable-sage"
   ];
 
+  hardeningDisable = ["fortify3"];
+
   doCheck = true;
 
   enableParallelBuilding = true;
