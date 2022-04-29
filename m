From: =?utf-8?q?Kristoffer_F=C3=B8llesdal?= <kfollesdal@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] github-runner: Avoid /homeless-shelter bug
Date: Fri, 29 Apr 2022 10:58:34 +0000
Message-ID: <170892.patch.d6093e7aafef@nixpkgs.nixlore.dev>
In-Reply-To: <170892@nixpkgs.nixlore.dev>
References: <170892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170892/commits/d6093e7aafefe76c412870e55a5b4c66fe9f1d7a
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit fix "homeless-shelter" bug that you sometimes get on local
builds:

"Failed to read NuGet.Config due to unauthorized access. Path:
'/homeless-shelter/.config/NuGet/NuGet.Config"

Sets HOME envrioment varibale in derivation to /tmp.
---
 .../tools/continuous-integration/github-runner/default.nix      | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/continuous-integration/github-runner/default.nix b/pkgs/development/tools/continuous-integration/github-runner/default.nix
index aa20eae8f19d..aae87fb976d7 100644
--- a/pkgs/development/tools/continuous-integration/github-runner/default.nix
+++ b/pkgs/development/tools/continuous-integration/github-runner/default.nix
@@ -105,6 +105,8 @@ stdenv.mkDerivation rec {
   configurePhase = ''
     runHook preConfigure
 
+    export HOME=$(mktemp -d)
+
     # Never use nuget.org
     nuget sources Disable -Name "nuget.org"
 
