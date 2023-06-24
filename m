From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] nuget-to-nix: set nullglob
Date: Sat, 24 Jun 2023 18:00:36 +0000
Message-ID: <239622.patch.f2027f496049@nixpkgs.nixlore.dev>
In-Reply-To: <239622@nixpkgs.nixlore.dev>
References: <239622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239622/commits/f2027f4960497d771df5ea1641f237a62fa36465
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This stops nuget-to-nix from failing when there are no packages in the
output.
---
 pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh b/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh
index ce2a7070ea31..86bc4482088b 100755
--- a/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh
+++ b/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh
@@ -1,6 +1,7 @@
 #!@runtimeShell@
 
 set -euo pipefail
+shopt -s nullglob
 
 export PATH="@binPath@"
 # used for glob ordering of package names
