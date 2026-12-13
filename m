From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/83] charge-lnd: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:29:37 +0000
Message-ID: <601939.patch.ff0de2a0e0ec@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/ff0de2a0e0ec1b9b87f62e9bae1c6c28cf222398
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: Id9f68857eea3114aae275e8161bf7de56a6a6964
---
 pkgs/by-name/ch/charge-lnd/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ch/charge-lnd/package.nix b/pkgs/by-name/ch/charge-lnd/package.nix
index dcc9eab1fe94..c177681cdb5e 100644
--- a/pkgs/by-name/ch/charge-lnd/package.nix
+++ b/pkgs/by-name/ch/charge-lnd/package.nix
@@ -42,8 +42,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
       --set PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION "python"
   '';
 
-  doInstallCheck = true;
-
   installCheckPhase = ''
     $out/bin/charge-lnd --help > /dev/null
   '';
