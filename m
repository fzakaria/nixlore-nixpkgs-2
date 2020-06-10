From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/zimports/default.nix
Date: Wed, 10 Jun 2020 07:43:53 +0000
Message-ID: <90026.patch.ab146e1ee94c@nixpkgs.nixlore.dev>
In-Reply-To: <90026@nixpkgs.nixlore.dev>
References: <90026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90026/commits/ab146e1ee94c01377ad5c753cded3118042dada5
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jon <jonringer@users.noreply.github.com>
---
 pkgs/development/python-modules/zimports/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/zimports/default.nix b/pkgs/development/python-modules/zimports/default.nix
index 9ddc602d7fa3..338dd93150b3 100644
--- a/pkgs/development/python-modules/zimports/default.nix
+++ b/pkgs/development/python-modules/zimports/default.nix
@@ -31,9 +31,7 @@ buildPythonPackage rec {
     mock
   ];
 
-  doInstallCheck = true;
-
-  installCheckPhase = ''
+  checkPhase = ''
     runHook preInstallCheck
     PYTHONPATH= $out/bin/zimports --help >/dev/null
     runHook postInstallCheck
