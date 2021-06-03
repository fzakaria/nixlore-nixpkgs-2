From: "sophrosyne97" <joshuaortiz@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gns3-server: fix build error
Date: Thu, 03 Jun 2021 22:40:31 +0000
Message-ID: <125580.patch.fb9ad3bd7abd@nixpkgs.nixlore.dev>
In-Reply-To: <125580@nixpkgs.nixlore.dev>
References: <125580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125580/commits/fb9ad3bd7abd478be203518f978a30ca3e6d2e75
X-GitHub-Login: sophrosyne97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/gns3/server.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/gns3/server.nix b/pkgs/applications/networking/gns3/server.nix
index b0d215c47bb4..47bf0eb106bf 100644
--- a/pkgs/applications/networking/gns3/server.nix
+++ b/pkgs/applications/networking/gns3/server.nix
@@ -24,7 +24,8 @@ in python.pkgs.buildPythonPackage {
 
   postPatch = ''
     substituteInPlace requirements.txt \
-      --replace "aiohttp==3.6.2" "aiohttp>=3.6.2"
+      --replace "aiohttp==3.6.2" "aiohttp>=3.6.2" \
+      --replace "py-cpuinfo==7.0.0" "py-cpuinfo>=8.0.0"
   '';
 
   propagatedBuildInputs = with python.pkgs; [
