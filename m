From: "souxd" <souxd@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hydrus: v520 -> v530
Date: Thu, 01 Jun 2023 11:53:13 +0000
Message-ID: <235378.patch.098986a06b03@nixpkgs.nixlore.dev>
In-Reply-To: <235378@nixpkgs.nixlore.dev>
References: <235378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235378/commits/098986a06b0327bfb8220fabd3236eb88cdd5db8
X-GitHub-Login: souxd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/hydrus/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/graphics/hydrus/default.nix b/pkgs/applications/graphics/hydrus/default.nix
index ed8f2bef9e35..49bb71914e02 100644
--- a/pkgs/applications/graphics/hydrus/default.nix
+++ b/pkgs/applications/graphics/hydrus/default.nix
@@ -12,14 +12,14 @@
 
 python3Packages.buildPythonPackage rec {
   pname = "hydrus";
-  version = "520";
+  version = "530";
   format = "other";
 
   src = fetchFromGitHub {
     owner = "hydrusnetwork";
     repo = "hydrus";
     rev = "refs/tags/v${version}";
-    hash = "sha256-y8KfPe3cBBq/iPCG7hNXrZDkOSNi+qSir6rO/65SHkI=";
+    hash = "sha256-eENON/DHbw58AbzzBpR8Vkk0TuBkLEE8gxnAYp6RawM=";
   };
 
   nativeBuildInputs = [
@@ -105,8 +105,8 @@ python3Packages.buildPythonPackage rec {
 
     # install the hydrus binaries
     mkdir -p $out/bin
-    install -m0755 server.py $out/bin/hydrus-server
-    install -m0755 client.py $out/bin/hydrus-client
+    install -m0755 hydrus_server.py $out/bin/hydrus-server
+    install -m0755 hydrus_client.py $out/bin/hydrus-client
   '' + lib.optionalString enableSwftools ''
     mkdir -p $out/${python3Packages.python.sitePackages}/bin
     # swfrender seems to have to be called sfwrender_linux
