From: "David Lahm" <david@klinger-lahm.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] ucblogo: use fetchGit instead of fetchTarball.
Date: Tue, 06 Dec 2022 07:59:57 +0000
Message-ID: <204748.patch.8ab90d1f81e4@nixpkgs.nixlore.dev>
In-Reply-To: <204748@nixpkgs.nixlore.dev>
References: <204748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204748/commits/8ab90d1f81e42f78abe29007ac4c9794cceaa656
X-GitHub-Login: hllizi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/ucblogo/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/ucblogo/default.nix b/pkgs/development/interpreters/ucblogo/default.nix
index caecfbc055fe..e385a1f0f51c 100644
--- a/pkgs/development/interpreters/ucblogo/default.nix
+++ b/pkgs/development/interpreters/ucblogo/default.nix
@@ -13,9 +13,10 @@
 stdenv.mkDerivation {
   pname = "ucblogo";
   version = "6.2.2";
-  src = fetchTarball {
-    url = "https://github.com/jrincayc/ucblogo-code/archive/refs/tags/version_6.2.2.zip";
-    sha256 = "0vzzic9x1kclc2pn57cjwpb2q71h5pvn8cy2ancwww9l8i8qsb0p";
+  src = builtins.fetchGit {
+    rev = "0ba6ad1629f94a89f98e2bf884c1388c6ee78b6d";
+    ref = "master";
+    url = "https://github.com/jrincayc/ucblogo-code.git";
   };
   nativeBuildInputs = [
         autoreconfHook
