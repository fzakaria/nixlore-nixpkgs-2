From: "Zhong Jianxin" <azuwis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pianotrans: Use torch-bin on darwin
Date: Thu, 02 Mar 2023 03:06:14 +0000
Message-ID: <219104.patch.6fd335ff031c@nixpkgs.nixlore.dev>
In-Reply-To: <219104@nixpkgs.nixlore.dev>
References: <219104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219104/commits/6fd335ff031c7a9e377a15de5d42ca6c1ca8555f
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

torch on darwin is very slow, switch to torch-bin make it 10 times faster.
---
 pkgs/applications/audio/pianotrans/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/pianotrans/default.nix b/pkgs/applications/audio/pianotrans/default.nix
index e5848de03dac..ddac127b629a 100644
--- a/pkgs/applications/audio/pianotrans/default.nix
+++ b/pkgs/applications/audio/pianotrans/default.nix
@@ -1,10 +1,17 @@
 { lib
+, stdenv
 , fetchFromGitHub
 , python3
 , ffmpeg
 }:
 
-python3.pkgs.buildPythonApplication rec {
+let
+  python = python3.override (lib.optionalAttrs stdenv.isDarwin {
+    packageOverrides = self: super: {
+      torch = super.torch-bin;
+    };
+  });
+in python.pkgs.buildPythonApplication rec {
   pname = "pianotrans";
   version = "1.0.1";
   format = "setuptools";
@@ -16,7 +23,7 @@ python3.pkgs.buildPythonApplication rec {
     hash = "sha256-gRbyUQmPtGvx5QKAyrmeJl0stp7hwLBWwjSbJajihdE=";
   };
 
-  propagatedBuildInputs = with python3.pkgs; [
+  propagatedBuildInputs = with python.pkgs; [
     piano-transcription-inference
     torch
     tkinter
