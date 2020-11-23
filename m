From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] release.nix: remove aarch64 as blocker
Date: Mon, 23 Nov 2020 16:19:44 +0000
Message-ID: <104679.patch.654a1fa824d3@nixpkgs.nixlore.dev>
In-Reply-To: <104679@nixpkgs.nixlore.dev>
References: <104679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104679/commits/654a1fa824d3cff5146374b222f4c8862d1bb747
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The aarch64 build capacity has dropped significantly, making it
impossible to keep up with the x86_64 linux and darwin builders. This
blocks the advancing of nixpkgs-unstable.

At the time of writing, even though Hydra has hardly been occupied on
other branches, the aarch64 part of nixpkgs:trunk is hardly progressing;
only 3300 jobs have finished and still 28000 are queued.
---
 pkgs/top-level/release.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index cacc77fea30d..071f95e36647 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -11,7 +11,7 @@
 { nixpkgs ? { outPath = (import ../../lib).cleanSource ../..; revCount = 1234; shortRev = "abcdef"; revision = "0000000000000000000000000000000000000000"; }
 , officialRelease ? false
   # The platforms for which we build Nixpkgs.
-, supportedSystems ? [ "x86_64-linux" "x86_64-darwin" "aarch64-linux" ]
+, supportedSystems ? [ "x86_64-linux" "x86_64-darwin" ]
 , limitedSupportedSystems ? [ "i686-linux" ]
   # Strip most of attributes when evaluating to spare memory usage
 , scrubJobs ? true
