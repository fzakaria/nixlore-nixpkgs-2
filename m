From: "Robert T. McGibbon" <rmcgibbo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python37Packages.poetry: unbreak
Date: Tue, 27 Apr 2021 15:14:00 +0000
Message-ID: <120876.patch.29a5f2e27b97@nixpkgs.nixlore.dev>
In-Reply-To: <120876@nixpkgs.nixlore.dev>
References: <120876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120876/commits/29a5f2e27b97f8e9faf1cc3016b02557a8e34e09
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/poetry/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/poetry/default.nix b/pkgs/development/python-modules/poetry/default.nix
index 51e95efbee50..ad043e9f59e0 100644
--- a/pkgs/development/python-modules/poetry/default.nix
+++ b/pkgs/development/python-modules/poetry/default.nix
@@ -38,7 +38,7 @@ buildPythonPackage rec {
   postPatch = ''
     substituteInPlace pyproject.toml \
      --replace 'importlib-metadata = {version = "^1.6.0", python = "<3.8"}' \
-       'importlib-metadata = {version = ">=1.6,<2", python = "<3.8"}' \
+       'importlib-metadata = {version = ">=1.6", python = "<3.8"}' \
      --replace 'version = "^21.2.0"' 'version = ">=21.2"'
   '';
 
