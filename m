From: "Tom McLaughlin" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Add pythonImportsCheck and quote URL
Date: Sat, 22 May 2021 06:01:14 +0000
Message-ID: <123978.patch.b1581fc20966@nixpkgs.nixlore.dev>
In-Reply-To: <123978@nixpkgs.nixlore.dev>
References: <123978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123978/commits/b1581fc209667c57486a4ce2b4a23af56330502f
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/powerline-mem-segment/default.nix          | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/powerline-mem-segment/default.nix b/pkgs/development/python-modules/powerline-mem-segment/default.nix
index 411d13f22533..7bc38f2227ae 100644
--- a/pkgs/development/python-modules/powerline-mem-segment/default.nix
+++ b/pkgs/development/python-modules/powerline-mem-segment/default.nix
@@ -15,9 +15,11 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ psutil ];
 
+  pythonImportsCheck = [ "powerlinemem" ];
+
   meta = with lib; {
     description = "Segment for Powerline showing the current memory usage in percent or absolute values.";
-    homepage = https://github.com/mKaloer/powerline_mem_segment;
+    homepage = "https://github.com/mKaloer/powerline_mem_segment";
     license = licenses.asl20;
     maintainers = with maintainers; [ thomasjm ];
   };
