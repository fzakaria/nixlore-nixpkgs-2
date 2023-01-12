From: "Alyssa Ross" <alyssa.ross@unikie.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] augeas: enable parallel building
Date: Thu, 12 Jan 2023 00:52:54 +0000
Message-ID: <210285.patch.b310c156ed52@nixpkgs.nixlore.dev>
In-Reply-To: <210285@nixpkgs.nixlore.dev>
References: <210285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210285/commits/b310c156ed521b2bd18c3cbc9caf6ba79ec1f419
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested at -j4.

(cherry picked from commit 2430ebd340096dfad4277ddd0aaadb3b261e9135)
---
 pkgs/tools/system/augeas/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/system/augeas/default.nix b/pkgs/tools/system/augeas/default.nix
index d026ce05a77c..bea2edd553d4 100644
--- a/pkgs/tools/system/augeas/default.nix
+++ b/pkgs/tools/system/augeas/default.nix
@@ -11,6 +11,8 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ readline libxml2 ];
 
+  enableParallelBuilding = true;
+
   meta = with lib; {
     description = "Configuration editing tool";
     license = licenses.lgpl21Only;
