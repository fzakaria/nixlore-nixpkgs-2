From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] arrow-cpp: add runHook in installCheckPhase
Date: Thu, 04 Nov 2021 12:48:53 +0000
Message-ID: <144609.patch.5b3d97dc1ed2@nixpkgs.nixlore.dev>
In-Reply-To: <144609@nixpkgs.nixlore.dev>
References: <144609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144609/commits/5b3d97dc1ed2f525ba3b1b53c94ba2e92ea65f49
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/arrow-cpp/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
index 38d0e887a8c4..65706170e547 100644
--- a/pkgs/development/libraries/arrow-cpp/default.nix
+++ b/pkgs/development/libraries/arrow-cpp/default.nix
@@ -179,8 +179,12 @@ stdenv.mkDerivation rec {
       ];
     in
     ''
+      runHook preInstallCheck
+
       ctest -L unittest -V \
         --exclude-regex '^(${builtins.concatStringsSep "|" excludedTests})$'
+
+      runHook postInstallCheck
     '';
 
   meta = with lib; {
