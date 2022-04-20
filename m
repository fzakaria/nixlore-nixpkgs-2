From: "Florian" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/sentry-sdk/default.nix
Date: Wed, 20 Apr 2022 09:17:28 +0000
Message-ID: <169414.patch.9277e0002ae9@nixpkgs.nixlore.dev>
In-Reply-To: <169414@nixpkgs.nixlore.dev>
References: <169414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169414/commits/9277e0002ae9e99d2cd4ae1452ce4ed3f4e97e92
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/python-modules/sentry-sdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sentry-sdk/default.nix b/pkgs/development/python-modules/sentry-sdk/default.nix
index 8a450023d1f3..513e0a0acc4f 100644
--- a/pkgs/development/python-modules/sentry-sdk/default.nix
+++ b/pkgs/development/python-modules/sentry-sdk/default.nix
@@ -137,10 +137,10 @@ buildPythonPackage rec {
     "tests/integrations/pyramid/test_pyramid.py"
   ]
   # test crashes on aarch64
-  ++ (if stdenv.buildPlatform != "x86_64-linux" then [
+  ++ lib.optionals (stdenv.buildPlatform != "x86_64-linux") [
     "tests/test_transport.py"
     "tests/integrations/threading/test_threading.py"
-  ] else [ ]);
+  ];
 
   pythonImportsCheck = [
     "sentry_sdk"
