From: "Jason Miller" <aidenn0@geocities.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] etesync-dav fix missing dependencies
Date: Tue, 21 Jun 2022 05:19:18 +0000
Message-ID: <178402.patch.000dd056709f@nixpkgs.nixlore.dev>
In-Reply-To: <178402@nixpkgs.nixlore.dev>
References: <178402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178402/commits/000dd056709f2b86207a49660b47757dabb5a40f
X-GitHub-Login: jasom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

setuptools and pysocks are both needed for this to work

Fixes #178385
---
 pkgs/applications/misc/etesync-dav/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/misc/etesync-dav/default.nix b/pkgs/applications/misc/etesync-dav/default.nix
index 1c590451a9b8..701b8efacc9d 100644
--- a/pkgs/applications/misc/etesync-dav/default.nix
+++ b/pkgs/applications/misc/etesync-dav/default.nix
@@ -52,6 +52,8 @@ in python.pkgs.buildPythonApplication rec {
     flask
     flask-wtf
     msgpack
+    pysocks
+    setuptools
     (python.pkgs.toPythonModule (radicale3.override { python3 = python; }))
     requests
   ] ++ requests.optional-dependencies.socks;
