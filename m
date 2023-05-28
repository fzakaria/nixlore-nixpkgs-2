From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.opentracing: disable
Date: Sun, 28 May 2023 17:40:49 +0000
Message-ID: <234653.patch.ea94a9a03f4e@nixpkgs.nixlore.dev>
In-Reply-To: <234653@nixpkgs.nixlore.dev>
References: <234653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234653/commits/ea94a9a03f4ea5e9058edf2fe6259c7f6e76cb5a
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream project has been archived.

(cherry picked from commit 1b2c716b6801654686a5e86efce70eb4eae46ba1)
---
 pkgs/development/python-modules/opentracing/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/opentracing/default.nix b/pkgs/development/python-modules/opentracing/default.nix
index f21bf4aa7825..706c47714afe 100644
--- a/pkgs/development/python-modules/opentracing/default.nix
+++ b/pkgs/development/python-modules/opentracing/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, pythonAtLeast
 , isPy27
 , futures ? null
 , gevent
@@ -15,6 +16,10 @@ buildPythonPackage rec {
   version = "2.4.0";
   format = "setuptools";
 
+  # incompatible with asyncio changes in 3.11 and deprecated
+  # https://github.com/opentracing/specification/issues/163
+  disabled = pythonAtLeast "3.11";
+
   src = fetchPypi {
     inherit pname version;
     sha256 = "a173117e6ef580d55874734d1fa7ecb6f3655160b8b8974a2a1e98e5ec9c840d";
