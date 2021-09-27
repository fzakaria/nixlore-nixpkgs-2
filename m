From: "Eelco Dolstra" <edolstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Revert "nixpkgs-unstable channel: don't depend on the metrics job"
Date: Mon, 27 Sep 2021 14:36:00 +0000
Message-ID: <139633.patch.7f5d66c5ba3c@nixpkgs.nixlore.dev>
In-Reply-To: <139633@nixpkgs.nixlore.dev>
References: <139633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139633/commits/7f5d66c5ba3cb720cd7ab7685e24f672658164c0
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit e0f4ee72bc08beb30b840d662b2ded5a9b0888a3. The
metrics job no longer has a required system feature.
---
 pkgs/top-level/release.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index 571d345d21e5..fca5d3760942 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -90,6 +90,7 @@ let
           meta.description = "Release-critical builds for the Nixpkgs unstable channel";
           constituents =
             [ jobs.tarball
+              jobs.metrics
               jobs.manual
               jobs.lib-tests
               jobs.pkgs-lib-tests
