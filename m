From: "Leon" <leonvankammen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] searx: 1.0.0 -> 1.0.1 default password is changed now (otherwise app does not start)
Date: Wed, 27 Oct 2021 10:40:25 +0000
Message-ID: <143121.patch.47a2d29ebfd1@nixpkgs.nixlore.dev>
In-Reply-To: <143121@nixpkgs.nixlore.dev>
References: <143121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143121/commits/47a2d29ebfd14c37781935e6dc30cf064db75ef3
X-GitHub-Login: coderofsalvation
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/searx/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/web-apps/searx/default.nix b/pkgs/servers/web-apps/searx/default.nix
index afcded311160..dc00f2396db7 100644
--- a/pkgs/servers/web-apps/searx/default.nix
+++ b/pkgs/servers/web-apps/searx/default.nix
@@ -4,7 +4,7 @@ with python3Packages;
 
 toPythonModule (buildPythonApplication rec {
   pname = "searx";
-  version = "1.0.0";
+  version = "1.0.1";
 
   # pypi doesn't receive updates
   src = fetchFromGitHub {
@@ -59,6 +59,8 @@ toPythonModule (buildPythonApplication rec {
   pythonImportsCheck = [ "searx" ];
 
   postInstall = ''
+    # change default password (otherwise it wont run)
+    sed -i 's/ultrasecretkey/'$RANDOM'/g' $out/lib/python*/site-packages/searx/settings.yml
     # Create a symlink for easier access to static data
     mkdir -p $out/share
     ln -s ../${python3.sitePackages}/searx/static $out/share/
