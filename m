From: "Dave Aitken" <actionshrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] datadog-agent: add rtloader to LD_LIBRARY_PATH
Date: Sat, 31 Dec 2022 10:58:07 +0000
Message-ID: <208481.patch.d27841c30866@nixpkgs.nixlore.dev>
In-Reply-To: <208481@nixpkgs.nixlore.dev>
References: <208481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208481/commits/d27841c30866ac2141657da90678e4a333e5c606
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the python init error mentioned here:
https://github.com/NixOS/nixpkgs/issues/105221#issuecomment-1251150900

However, there are still issues with the derived python environment - for some
reason datadog_checks.base is not present in the env's site-packages, which all
the other checks depend on, so python loading still isn't working fully (but I
believe this is an improvement over what's there already at least).

(cherry picked from commit 845e54e94b4bfba4b99ce636f35415e4d5d86d08)
---
 pkgs/tools/networking/dd-agent/datadog-agent.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/dd-agent/datadog-agent.nix b/pkgs/tools/networking/dd-agent/datadog-agent.nix
index f2013c4889ee..b83083936a31 100644
--- a/pkgs/tools/networking/dd-agent/datadog-agent.nix
+++ b/pkgs/tools/networking/dd-agent/datadog-agent.nix
@@ -100,8 +100,7 @@ in buildGo118Module rec {
 
     wrapProgram "$out/bin/agent" \
       --set PYTHONPATH "$out/${python.sitePackages}"'' + lib.optionalString withSystemd '' \
-      --prefix LD_LIBRARY_PATH : ${lib.getLib systemd}/lib
-  '';
+      --prefix LD_LIBRARY_PATH : '' + lib.makeLibraryPath [ (lib.getLib systemd) rtloader ];
 
   meta = with lib; {
     description = ''
