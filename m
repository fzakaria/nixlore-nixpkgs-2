From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] writers: fix fsharp writer
Date: Sat, 22 Jul 2023 13:31:43 +0000
Message-ID: <244835.patch.c04c43ccd1f7@nixpkgs.nixlore.dev>
In-Reply-To: <244835@nixpkgs.nixlore.dev>
References: <244835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244835/commits/c04c43ccd1f7b789ffc3363d9c46fb98e79afd41
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dotnet needs a writable $HOME to operate
---
 pkgs/build-support/writers/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/writers/default.nix b/pkgs/build-support/writers/default.nix
index 3016a45b8a0f..faac553dee3f 100644
--- a/pkgs/build-support/writers/default.nix
+++ b/pkgs/build-support/writers/default.nix
@@ -340,6 +340,7 @@ let
     };
 
     fsi = writeBash "fsi" ''
+      export HOME=$NIX_BUILD_TOP/.home
       export DOTNET_SKIP_FIRST_TIME_EXPERIENCE=1
       export DOTNET_CLI_TELEMETRY_OPTOUT=1
       export DOTNET_NOLOGO=1
