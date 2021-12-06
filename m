From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/nose-randomly/default.nix
Date: Mon, 06 Dec 2021 20:55:59 +0000
Message-ID: <149128.patch.3815f91f8d6b@nixpkgs.nixlore.dev>
In-Reply-To: <149128@nixpkgs.nixlore.dev>
References: <149128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149128/commits/3815f91f8d6be78628c916a03d91d0b0a3690718
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nose-randomly/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/nose-randomly/default.nix b/pkgs/development/python-modules/nose-randomly/default.nix
index 09e827d53a5f..94f64028d669 100644
--- a/pkgs/development/python-modules/nose-randomly/default.nix
+++ b/pkgs/development/python-modules/nose-randomly/default.nix
@@ -20,7 +20,9 @@ buildPythonPackage rec {
   checkPhase = if stdenv.isDarwin then ''
     # Work around "OSError: AF_UNIX path too long"
     TMPDIR="/tmp" nosetests
-  '' else "nosetests";
+  '' else ''
+    nosetests
+  '';
 
   meta = with lib; {
     description = "Nose plugin to randomly order tests and control random.seed";
