From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.requests-cache: remove attrs version constraint
Date: Wed, 17 Aug 2022 22:47:55 +0000
Message-ID: <187185.patch.1cf24a9a0c00@nixpkgs.nixlore.dev>
In-Reply-To: <187185@nixpkgs.nixlore.dev>
References: <187185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187185/commits/1cf24a9a0c0049af84cee4f79437cdf4acbd8d18
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no functional reason why attrs (and cattrs) need to be
restricted, but the versions are in flux right now. Please read
and follow the following issue for the latest:

  https://github.com/requests-cache/requests-cache/issues/675
---
 .../python-modules/requests-cache/default.nix     | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/development/python-modules/requests-cache/default.nix b/pkgs/development/python-modules/requests-cache/default.nix
index 23d24c944565..569a29d9b5cb 100644
--- a/pkgs/development/python-modules/requests-cache/default.nix
+++ b/pkgs/development/python-modules/requests-cache/default.nix
@@ -42,6 +42,21 @@ buildPythonPackage rec {
     poetry-core
   ];
 
+  postPatch = ''
+    #
+    # There is no functional reason why attrs (and cattrs) need to be
+    # restricted, but the versions are in flux right now. Please read
+    # and follow the following issue for the latest:
+    #
+    #   https://github.com/requests-cache/requests-cache/issues/675
+    #
+    # This can be removed once that issue is resolved, or if the new
+    # major version is released.
+    #
+    substituteInPlace pyproject.toml \
+      --replace 'attrs         = "^21.2"' 'attrs         = ">=21.2"'
+  '';
+
   propagatedBuildInputs = [
     appdirs
     attrs
