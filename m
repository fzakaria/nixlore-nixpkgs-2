From: "Andrew Kvalheim" <andrew@kvalhe.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] picard: disable autoupdate
Date: Wed, 06 Sep 2023 17:39:25 +0000
Message-ID: <253669.patch.efb0b2f9c736@nixpkgs.nixlore.dev>
In-Reply-To: <253669@nixpkgs.nixlore.dev>
References: <253669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253669/commits/efb0b2f9c7368072be0c2b2bb79e7f86356f3f84
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

re metabrainz/picard#1024
---
 pkgs/applications/audio/picard/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/audio/picard/default.nix b/pkgs/applications/audio/picard/default.nix
index f5f420aab0bd..a9eab5835db4 100644
--- a/pkgs/applications/audio/picard/default.nix
+++ b/pkgs/applications/audio/picard/default.nix
@@ -58,6 +58,8 @@ pythonPackages.buildPythonApplication rec {
     pyyaml
   ];
 
+  setupPyGlobalFlags = [ "build" "--disable-autoupdate" ];
+
   preCheck = ''
     export HOME=$(mktemp -d)
   '';
