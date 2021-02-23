From: "Christopher League" <league@contrapunctus.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] clips: 6.30 -> 6.31; adding runHooks as advised
Date: Tue, 23 Feb 2021 16:10:29 +0000
Message-ID: <114132.patch.6ac9a4381bef@nixpkgs.nixlore.dev>
In-Reply-To: <114132@nixpkgs.nixlore.dev>
References: <114132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114132/commits/6ac9a4381befbaca5ccd32744ac5f3eb2479e9e4
X-GitHub-Login: league
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/clips/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/interpreters/clips/default.nix b/pkgs/development/interpreters/clips/default.nix
index b67490f57c52..c9b27f818605 100644
--- a/pkgs/development/interpreters/clips/default.nix
+++ b/pkgs/development/interpreters/clips/default.nix
@@ -10,10 +10,14 @@ stdenv.mkDerivation rec {
     sha256 = "165k0z7dsv04q432sanmw0jxmxwf56cnhsdfw5ffjqxd3lzkjnv6";
   };
   buildPhase = ''
+    runHook preBuild
     make -C core
+    runHook postBuild
   '';
   installPhase = ''
+    runHook preInstall
     install -D -t $out/bin core/clips
+    runHook postInstall
   '';
   meta = with lib; {
     description = "A Tool for Building Expert Systems";
