From: "Amanda Cameron" <amandagcameron+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pleroma: Add stripDebug=false
Date: Thu, 22 Sep 2022 19:43:26 +0000
Message-ID: <192472.patch.d3324db8f100@nixpkgs.nixlore.dev>
In-Reply-To: <192472@nixpkgs.nixlore.dev>
References: <192472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192472/commits/d3324db8f100a28d8833ff96c77967779cd55021
X-GitHub-Login: AmandaCameron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With https://github.com/NixOS/nixpkgs/pull/191237 the debug information
is getting stripped by mixRelease. This seems to break pleroma for some
reason I don't understand. This commit triggers the escape hatch added
by the PR, to pleroma to work again. I confirmed this with the NixOS
pleroma test.
---
 pkgs/servers/pleroma/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/pleroma/default.nix b/pkgs/servers/pleroma/default.nix
index 3bea304ebc9d..e4204f28f1d5 100644
--- a/pkgs/servers/pleroma/default.nix
+++ b/pkgs/servers/pleroma/default.nix
@@ -16,6 +16,7 @@ beamPackages.mixRelease rec {
     rev = "v${version}";
     sha256 = "sha256-x8j/2Eot/EEHsedgZntB5MPxlYMNDlFyZtmiMdhcS7U=";
   };
+  stripDebug = false;
 
   mixNixDeps = import ./mix.nix {
     inherit beamPackages lib;
