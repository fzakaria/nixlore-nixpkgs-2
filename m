From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] openshot-qt: expose openshot dependencies
Date: Tue, 02 Nov 2021 16:03:57 +0000
Message-ID: <144257.patch.60b2796daf06@nixpkgs.nixlore.dev>
In-Reply-To: <144257@nixpkgs.nixlore.dev>
References: <144257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144257/commits/60b2796daf066b62498cd5fcde0899621a590cba
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/openshot-qt/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/video/openshot-qt/default.nix b/pkgs/applications/video/openshot-qt/default.nix
index ac396f4be80a..41f64acfa03e 100644
--- a/pkgs/applications/video/openshot-qt/default.nix
+++ b/pkgs/applications/video/openshot-qt/default.nix
@@ -42,6 +42,11 @@ mkDerivationWith python3Packages.buildPythonApplication rec {
 
   doCheck = false;
 
+  passthru = {
+    inherit libopenshot;
+    inherit (libopenshot) libopenshot-audio;
+  };
+
   meta = with lib; {
     homepage = "http://openshot.org/";
     description = "Free, open-source video editor";
