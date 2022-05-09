From: "Florian" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/development/python-modules/sanic/default.nix
Date: Mon, 09 May 2022 09:40:45 +0000
Message-ID: <172155.patch.622f9e36285e@nixpkgs.nixlore.dev>
In-Reply-To: <172155@nixpkgs.nixlore.dev>
References: <172155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172155/commits/622f9e36285e6b515d0f205c8d12b11b524e527a
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/python-modules/sanic/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/sanic/default.nix b/pkgs/development/python-modules/sanic/default.nix
index 3b9521843af5..a76f7b726816 100644
--- a/pkgs/development/python-modules/sanic/default.nix
+++ b/pkgs/development/python-modules/sanic/default.nix
@@ -126,15 +126,13 @@ buildPythonPackage rec {
     # noisy_exceptions sometimes missing from sanic stdout
     "test_noisy_exceptions"
     # test fail on aarch64
-  ] ++ (if stdenv.hostPlatform.system == "aarch64-linux"
-  then [
+  ] ++ lib.optionals (stdenv.hostPlatform.system == "aarch64-linux") [
     "test_tls_wrong_options"
     "test_cookie_expires"
     "test_gunicorn_worker"
     "test_gunicorn_worker_no_logs"
     "test_gunicorn_worker_with_logs"
-  ]
-  else [ ]);
+  ];
 
 
   disabledTestPaths = [
