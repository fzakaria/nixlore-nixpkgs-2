From: "Thibault Gagnaux" <tgagnaux@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] teams: wrap teams binary
Date: Thu, 27 Jan 2022 14:00:40 +0000
Message-ID: <157006.patch.38141dd175dc@nixpkgs.nixlore.dev>
In-Reply-To: <157006@nixpkgs.nixlore.dev>
References: <157006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157006/commits/38141dd175dc8f400e75c97380037f4781c813e0
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A simple symlink of the `teams` binary failed with the
message:

```log
[28971:0127/131031.069732:FATAL:electron_main_delegate_mac.mm(71)] Unable to find helper app
```

A wrapper, however, works.
---
 .../networking/instant-messengers/teams/default.nix        | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/teams/default.nix b/pkgs/applications/networking/instant-messengers/teams/default.nix
index 9a2fd8ed9608..79add7b6e1c1 100644
--- a/pkgs/applications/networking/instant-messengers/teams/default.nix
+++ b/pkgs/applications/networking/instant-messengers/teams/default.nix
@@ -16,6 +16,7 @@
 , nodePackages
 , xar
 , cpio
+, makeWrapper
 , enableRectOverlay ? false }:
 
 let 
@@ -132,10 +133,10 @@ let
 
       src = fetchurl {
         url = "https://statics.teams.cdn.office.net/production-osx/${version}/Teams_osx.pkg";
-        sha256 = "TlQEYNvIkQ7drkS2SInTe26iYRdf3u3kptRcgQMEVqk=";
+        sha256 = "1mg6a3b3954w4xy5rlcrwxczymygl61dv2rxqp45sjcsh3hp39q0";
       };
 
-      buildInputs = [ xar cpio ];
+      buildInputs = [ xar cpio makeWrapper ];
 
       unpackPhase = ''
         xar -xf $src
@@ -151,7 +152,7 @@ let
         runHook preInstallPhase
         mkdir -p $out/{Applications/${appName},bin}
         cp -R . $out/Applications/${appName}
-        ln -s $out/Applications/${appName}/Contents/MacOS/Teams $out/bin/teams
+        makeWrapper $out/Applications/${appName}/Contents/MacOS/Teams $out/bin/teams
         runHook postInstallPhase
       '';
     };
