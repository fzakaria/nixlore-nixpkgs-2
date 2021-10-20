From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pspg: 5.3.5 -> 5.4.1
Date: Wed, 20 Oct 2021 01:52:31 +0000
Message-ID: <142280.patch.b5780d4d3919@nixpkgs.nixlore.dev>
In-Reply-To: <142280@nixpkgs.nixlore.dev>
References: <142280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142280/commits/b5780d4d3919a760f1b083db9b1377339db1a1c9
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/pspg/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/pspg/default.nix b/pkgs/tools/misc/pspg/default.nix
index b54c2e37d280..ecf59bc47c4a 100644
--- a/pkgs/tools/misc/pspg/default.nix
+++ b/pkgs/tools/misc/pspg/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "pspg";
-  version = "5.3.5";
+  version = "5.4.1";
 
   src = fetchFromGitHub {
     owner = "okbob";
     repo = pname;
     rev = version;
-    sha256 = "sha256-xJ7kgEvIsTufAZa5x3YpElTc74nEs9C+baVjbheHySM=";
+    sha256 = "1pi9dbjhd2mj11p3hx74f3rr8ysriq7sy2x012r0kil3b5xzpv2p";
   };
 
   nativeBuildInputs = [ pkg-config installShellFiles ];
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
   makeFlags = [ "PREFIX=${placeholder "out"}" ];
 
   postInstall = ''
-    installShellCompletion --bash --name pspg.bash bash-completion.sh
+    installShellCompletion --bash --cmd pspg bash-completion.sh
   '';
 
   meta = with lib; {
