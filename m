From: "Simon Schoeters" <b2282e9d-46e8-4ec4-946a-b6ad84078b1c@astil.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] Run tests when building
Date: Wed, 05 Apr 2023 19:16:12 +0000
Message-ID: <224858.patch.3935158cf3f4@nixpkgs.nixlore.dev>
In-Reply-To: <224858@nixpkgs.nixlore.dev>
References: <224858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224858/commits/3935158cf3f43ac12d17ca889401875d15a764fc
X-GitHub-Login: cimm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/scalingo/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/scalingo/default.nix b/pkgs/development/tools/scalingo/default.nix
index 6188c1900653..74e3a4944880 100644
--- a/pkgs/development/tools/scalingo/default.nix
+++ b/pkgs/development/tools/scalingo/default.nix
@@ -11,7 +11,9 @@ buildGoModule rec {
     sha256 = "sha256-dMiOGPQ2wodVdB43Sk3GfEFYIU/W2K9DG/4hhVxb1fs=";
   };
 
-  doCheck = false;
+  preConfigure = ''
+    export HOME=$TMPDIR
+  '';
 
   vendorHash = null;
 
