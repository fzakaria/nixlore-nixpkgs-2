From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rename buildCanExecuteHost to buildPlatformCanExecuteHostPlatform
Date: Fri, 10 Mar 2023 04:25:38 +0000
Message-ID: <220435.patch.9a1683e201ba@nixpkgs.nixlore.dev>
In-Reply-To: <220435@nixpkgs.nixlore.dev>
References: <220435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220435/commits/9a1683e201ba7c18bfcada449a104b07757f7ef0
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/220435#discussion_r1132068351
---
 pkgs/stdenv/generic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
index 9b4043299787..6dc31e9e864c 100644
--- a/pkgs/stdenv/generic/default.nix
+++ b/pkgs/stdenv/generic/default.nix
@@ -77,7 +77,7 @@ let
 
   stdenv = (stdenv-overridable argsStdenv);
 
-  buildCanExecuteHost = buildPlatform.canExecute hostPlatform;
+  buildPlatformCanExecuteHostPlatform = buildPlatform.canExecute hostPlatform;
 
   # The stdenv that we are producing.
   in
@@ -140,7 +140,7 @@ let
         platforms = lib.platforms.all;
       };
 
-      inherit buildPlatform hostPlatform targetPlatform buildCanExecuteHost;
+      inherit buildPlatform hostPlatform targetPlatform buildPlatformCanExecuteHostPlatform;
 
       inherit extraNativeBuildInputs extraBuildInputs
         __extraImpureHostDeps extraSandboxProfile;
