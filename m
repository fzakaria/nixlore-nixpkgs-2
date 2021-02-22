From: "kvtb" <76634406+kvtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/15] ammonite: make amm-dependencies.txt sorted
Date: Mon, 22 Feb 2021 01:08:23 +0000
Message-ID: <113967.patch.fd5cf2a26a89@nixpkgs.nixlore.dev>
In-Reply-To: <113967@nixpkgs.nixlore.dev>
References: <113967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113967/commits/fd5cf2a26a89a9ec7de45648e1ca8e3c557bdacc
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

only for readability
---
 pkgs/development/tools/ammonite/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/ammonite/default.nix b/pkgs/development/tools/ammonite/default.nix
index 6b0e39c4ba94..ac7e7b9fa039 100644
--- a/pkgs/development/tools/ammonite/default.nix
+++ b/pkgs/development/tools/ammonite/default.nix
@@ -74,8 +74,8 @@ let
                       ''}
 
           # list of already loaded artifacts
-          echo ${lib.escapeShellArg (lib.concatMapStringsSep "\n" (x: x.spec) deps)} > amm-dependencies.txt
-          zip ammonite_${scala.version}-${version}.jar amm-dependencies.txt
+          echo ${lib.escapeShellArg (lib.concatStringsSep "\n" (lib.naturalSort (map (x: x.spec) deps)))} > amm-dependencies.txt
+          zip ammonite_${scala.version}-${version}.jar                                                      amm-dependencies.txt
       '';
 
       installPhase = ''
