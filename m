From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.google-auth-oauthlib: fix build on darwin
Date: Mon, 05 Dec 2022 04:29:15 +0000
Message-ID: <204589.patch.ca40c2991d97@nixpkgs.nixlore.dev>
In-Reply-To: <204589@nixpkgs.nixlore.dev>
References: <204589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204589/commits/ca40c2991d973c48c622c9ed3c825ee99354743d
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/google-auth-oauthlib/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/google-auth-oauthlib/default.nix b/pkgs/development/python-modules/google-auth-oauthlib/default.nix
index 9f70702883a0..d051bc4fb5b5 100644
--- a/pkgs/development/python-modules/google-auth-oauthlib/default.nix
+++ b/pkgs/development/python-modules/google-auth-oauthlib/default.nix
@@ -34,7 +34,9 @@ buildPythonPackage rec {
   ];
 
   disabledTests = lib.optionals stdenv.isDarwin [
+    # requires loopback networking
     "test_run_local_server"
+    "test_get_user_credentials"
   ];
 
   pythonImportsCheck = [
