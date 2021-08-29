From: "Joseph Crail" <jbcrail@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Add missing phase hooks
Date: Sun, 29 Aug 2021 05:01:52 +0000
Message-ID: <136078.patch.647b76bf9e06@nixpkgs.nixlore.dev>
In-Reply-To: <136078@nixpkgs.nixlore.dev>
References: <136078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136078/commits/647b76bf9e0679912003446606ee301a20099bb3
X-GitHub-Login: jbcrail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/dwz/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/tools/misc/dwz/default.nix b/pkgs/development/tools/misc/dwz/default.nix
index ad7ba2df77f0..eeabf729a5c2 100644
--- a/pkgs/development/tools/misc/dwz/default.nix
+++ b/pkgs/development/tools/misc/dwz/default.nix
@@ -12,8 +12,12 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ elfutils ];
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p "$out/bin"
     cp dwz "$out/bin"
+
+    runHook postInstall
   '';
 
   meta = with lib; {
