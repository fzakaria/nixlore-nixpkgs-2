From: "Matt Huszagh" <huszaghmatt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] vivado: migrate some buildInputs to nativeBuildInputs and remove others
Date: Sat, 18 Jul 2020 18:58:15 +0000
Message-ID: <93436.patch.526557d31b97@nixpkgs.nixlore.dev>
In-Reply-To: <93436@nixpkgs.nixlore.dev>
References: <93436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93436/commits/526557d31b972e9dee7efe8fc734b0de293ff2a7
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/electronics/vivado/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/electronics/vivado/default.nix b/pkgs/applications/science/electronics/vivado/default.nix
index 402bff52a396..6171ac319904 100644
--- a/pkgs/applications/science/electronics/vivado/default.nix
+++ b/pkgs/applications/science/electronics/vivado/default.nix
@@ -40,12 +40,13 @@ stdenv.mkDerivation rec {
     sha256 = "06pb4wjz76wlwhhzky9vkyi4aq6775k63c2kw3j9prqdipxqzf9j";
   };
 
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
   buildInputs = [
-    patchelf
     procps
     ncurses5
-    makeWrapper
-    coreutils
   ];
 
   postPatch = ''
