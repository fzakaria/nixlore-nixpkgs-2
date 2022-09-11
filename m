From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] http-prompt: 1.0.0 -> 2.1.0
Date: Sun, 11 Sep 2022 08:46:05 +0000
Message-ID: <190756.patch.2a06ce227080@nixpkgs.nixlore.dev>
In-Reply-To: <190756@nixpkgs.nixlore.dev>
References: <190756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190756/commits/2a06ce227080bae11761fd32bb83ff3cb1d05a73
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/tools/networking/http-prompt/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/http-prompt/default.nix b/pkgs/tools/networking/http-prompt/default.nix
index e0f2d33623aa..8fce232cdb17 100644
--- a/pkgs/tools/networking/http-prompt/default.nix
+++ b/pkgs/tools/networking/http-prompt/default.nix
@@ -2,13 +2,13 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "http-prompt";
-  version = "1.0.0";
+  version = "2.1.0";
 
   src = fetchFromGitHub {
     rev = "v${version}";
     repo = "http-prompt";
     owner = "httpie";
-    sha256 = "0kngz2izcqjphbrdkg489p0xmf65xjc8ki1a2szcc8sgwc7z74xy";
+    sha256 = "sha256-e4GyuxCeXYNsnBXyjIJz1HqSrqTGan0N3wxUFS+Hvkw=";
   };
 
   propagatedBuildInputs = with python3Packages; [
@@ -18,6 +18,7 @@ python3Packages.buildPythonApplication rec {
     (python.pkgs.callPackage ../../../development/python-modules/prompt-toolkit/1.nix {})
     pygments
     six
+    pyyaml
   ];
 
   checkPhase = ''
