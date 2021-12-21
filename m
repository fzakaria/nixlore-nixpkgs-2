From: "JST" <steinbach_j@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pyradio: add requests and dnspython modules
Date: Tue, 21 Dec 2021 15:05:40 +0000
Message-ID: <151584.patch.6c00a15a5f6b@nixpkgs.nixlore.dev>
In-Reply-To: <151584@nixpkgs.nixlore.dev>
References: <151584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151584/commits/6c00a15a5f6bf4fa08ac8849c2b5521aee57a10e
X-GitHub-Login: j-steinbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds the missing 'requests' and 'dnspython' modules for the
radio-browser functionality, based on the pyradio packaging readme.

See https://github.com/coderholic/pyradio#packaging-pyradio and https://github.com/NixOS/nixpkgs/issues/151428.
---
 pkgs/applications/audio/pyradio/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/applications/audio/pyradio/default.nix b/pkgs/applications/audio/pyradio/default.nix
index ec937565aa24..52dce5b2f02a 100644
--- a/pkgs/applications/audio/pyradio/default.nix
+++ b/pkgs/applications/audio/pyradio/default.nix
@@ -11,6 +11,15 @@ python3Packages.buildPythonApplication rec {
     sha256 = "04asw5alkkf2q5iixswarj6ddb0y4a6ixm7cckl6204jiyxpv6kc";
   };
 
+  propagatedBuildInputs = with python3Packages; [
+    dnspython
+    requests
+  ];
+
+  prePatch = ''
+    sed -i 's/distro = None/distro = NixOS/' pyradio/config
+  '';
+
   checkPhase = ''
     $out/bin/pyradio --help
   '';
