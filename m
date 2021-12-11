From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] python3.pkgs.datashape: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:06:16 +0000
Message-ID: <150251.patch.aeb7c1feb24d@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/aeb7c1feb24dd0b0bfc189e78496a187a8ae4b4b
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 pkgs/development/python-modules/datashape/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/datashape/default.nix b/pkgs/development/python-modules/datashape/default.nix
index 50bde25cf444..10938dc7d173 100644
--- a/pkgs/development/python-modules/datashape/default.nix
+++ b/pkgs/development/python-modules/datashape/default.nix
@@ -9,7 +9,7 @@
 }:
 
 let
-  # Fetcher function looks similar to fetchPypi.
+  # Fetcher function looks similar to fetchFromGitHub.
   # Allows for easier overriding, without having to know
   # how the source is actually fetched.
   fetcher = {pname, version, sha256}: fetchFromGitHub {
