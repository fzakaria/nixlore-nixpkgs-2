From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] build-fhs-userenv-bubblewrap: add extraBeforeLaunchCommand which runs before execing bwrap
Date: Tue, 01 Nov 2022 02:29:50 +0000
Message-ID: <198869.patch.6d80a47f5599@nixpkgs.nixlore.dev>
In-Reply-To: <198869@nixpkgs.nixlore.dev>
References: <198869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198869/commits/6d80a47f5599eba5f2cf59115f680ea1831aa7a9
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows for further customization of environment without needing to double wrap
---
 pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix b/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix
index c539d671e983..60092b8bf215 100644
--- a/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix
+++ b/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix
@@ -9,6 +9,7 @@ args @ {
 , meta ? {}
 , passthru ? {}
 , extraBwrapArgs ? []
+, extraBeforeLaunchCommand ? ""
 , unshareUser ? true
 , unshareIpc ? true
 , unsharePid ? true
@@ -176,6 +177,7 @@ let
       ${concatStringsSep "\n  " extraBwrapArgs}
       ${init runScript}/bin/${name}-init ${initArgs}
     )
+    ${extraBeforeLaunchCommand}
     exec "''${cmd[@]}"
   '';
 
