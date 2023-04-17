From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.dropbox: substitute the correct version number pending upstream fix
Date: Mon, 17 Apr 2023 06:41:02 +0000
Message-ID: <226595.patch.80d122ea298c@nixpkgs.nixlore.dev>
In-Reply-To: <226595@nixpkgs.nixlore.dev>
References: <226595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226595/commits/80d122ea298c75bd5c32bf159a8bf5d37c0908f7
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dropbox/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/dropbox/default.nix b/pkgs/development/python-modules/dropbox/default.nix
index e63cfe695277..0264879fdc20 100644
--- a/pkgs/development/python-modules/dropbox/default.nix
+++ b/pkgs/development/python-modules/dropbox/default.nix
@@ -46,6 +46,10 @@ buildPythonPackage rec {
       --replace "'pytest-runner == 5.2.0'," ""
     substituteInPlace test/requirements.txt \
       --replace ">=2.*" ">=2.0"
+    # FIXME: Upstream is slow in fixing this; remove with the next version
+    # https://github.com/dropbox/dropbox-sdk-python/issues/465
+    substituteInPlace dropbox/dropbox_client.py \
+      --replace "__version__ = '0.0.0'" "__version__ = '${version}'"
   '';
 
   doCheck = true;
