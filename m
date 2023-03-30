From: "wzy" <32936898+Freed-Wu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchPypi: fix computeWheelUrl
Date: Thu, 30 Mar 2023 10:37:45 +0000
Message-ID: <223897.patch.6447e6a29c0c@nixpkgs.nixlore.dev>
In-Reply-To: <223897@nixpkgs.nixlore.dev>
References: <223897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223897/commits/6447e6a29c0ce0d6a265b3131c84c28884d089e7
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchpypi/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchpypi/default.nix b/pkgs/build-support/fetchpypi/default.nix
index ebd277cd2bdf..7c61dbf41f16 100644
--- a/pkgs/build-support/fetchpypi/default.nix
+++ b/pkgs/build-support/fetchpypi/default.nix
@@ -12,7 +12,7 @@ let
 
     computeSourceUrl = {pname, version, extension ? "tar.gz"}:
     # Fetch a source tarball.
-      "mirror://pypi/${builtins.substring 0 1 pname}/${pname}/${pname}-${version}.${extension}";
+      "mirror://pypi/${builtins.substring 0 1 pname}/${pname}/${builtins.replaceStrings ["-"] ["_"] pname}-${version}.${extension}";
 
     compute = (if format == "wheel" then computeWheelUrl
       else if format == "setuptools" then computeSourceUrl
