From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glances: add py-cpuinfo dependency
Date: Sun, 25 Oct 2020 09:46:12 +0000
Message-ID: <101639.patch.b3053385e5cd@nixpkgs.nixlore.dev>
In-Reply-To: <101639@nixpkgs.nixlore.dev>
References: <101639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101639/commits/b3053385e5cdf956da99bab1549f3a33bb6f4f37
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This enables the Quicklook CPU info module.
---
 pkgs/applications/system/glances/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/system/glances/default.nix b/pkgs/applications/system/glances/default.nix
index 6b77914539cc..b0bd5cc8b150 100644
--- a/pkgs/applications/system/glances/default.nix
+++ b/pkgs/applications/system/glances/default.nix
@@ -4,6 +4,7 @@
 , bottle, pysnmp
 , hddtemp
 , netifaces # IP module
+, py-cpuinfo
 }:
 
 buildPythonApplication rec {
@@ -41,6 +42,7 @@ buildPythonApplication rec {
     psutil
     pysnmp
     setuptools
+    py-cpuinfo
   ] ++ lib.optional stdenv.isLinux hddtemp;
 
   preConfigure = ''
