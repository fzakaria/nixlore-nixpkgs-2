From: "Reynald Affeldt" <reynald.affeldt@aist.go.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mathcomp-infotheo: 0.5.1 -> 0.5.2
Date: Tue, 20 Jun 2023 08:49:30 +0000
Message-ID: <238729.patch.4c6d5fbc2bde@nixpkgs.nixlore.dev>
In-Reply-To: <238729@nixpkgs.nixlore.dev>
References: <238729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238729/commits/4c6d5fbc2bde8fd78e0da03ff9b705fcf64a32a0
X-GitHub-Login: affeldt-aist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/mathcomp-infotheo/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/coq-modules/mathcomp-infotheo/default.nix b/pkgs/development/coq-modules/mathcomp-infotheo/default.nix
index 6a8bd17628d1..d0bb3fb54a90 100644
--- a/pkgs/development/coq-modules/mathcomp-infotheo/default.nix
+++ b/pkgs/development/coq-modules/mathcomp-infotheo/default.nix
@@ -6,9 +6,11 @@ mkCoqDerivation {
   owner = "affeldt-aist";
   inherit version;
   defaultVersion = with lib.versions; lib.switch [ coq.version mathcomp-analysis.version] [
+    { cases = [ (isGe "8.17") (isGe "0.6.0") ];                  out = "0.5.2"; }
     { cases = [ (range "8.15" "8.16") (range "0.5.4" "0.6.2") ]; out = "0.5.1"; }
   ] null;
   release."0.5.1".sha256 = "sha256-yBBl5l+V+dggsg5KM59Yo9CULKog/xxE8vrW+ZRnX7Y=";
+  release."0.5.2".sha256 = "sha256-8WAnAV53c0pMTdwj8XcUDUkLZbpUgIQbEOgOb63uHQA=";
 
   propagatedBuildInputs = [ mathcomp-analysis ];
 
