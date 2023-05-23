From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchFromSourcehut: expose `gitRepoUrl` to consumers
Date: Tue, 23 May 2023 10:42:57 +0000
Message-ID: <233594.patch.14e4ed8729a9@nixpkgs.nixlore.dev>
In-Reply-To: <233594@nixpkgs.nixlore.dev>
References: <233594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233594/commits/14e4ed8729a96e2ab8d17c656b7ea8a1af2bd880
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

notable consumers include `unstableGitUpdater`.
other git-like fetchers (`fetchFromGitHub`) already do this.
---
 pkgs/build-support/fetchsourcehut/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchsourcehut/default.nix b/pkgs/build-support/fetchsourcehut/default.nix
index 983b5683eb1c..ed6e85bd639b 100644
--- a/pkgs/build-support/fetchsourcehut/default.nix
+++ b/pkgs/build-support/fetchsourcehut/default.nix
@@ -15,7 +15,8 @@ with lib;
 assert (lib.assertOneOf "vc" vc [ "hg" "git" ]);
 
 let
-  baseUrl = "https://${vc}.${domain}/${owner}/${repo}";
+  urlFor = resource: "https://${resource}.${domain}/${owner}/${repo}";
+  baseUrl = urlFor vc;
   baseArgs = {
     inherit name;
   } // removeAttrs args [
@@ -42,6 +43,9 @@ let
         postFetch = optionalString (vc == "hg") ''
           rm -f "$out/.hg_archival.txt"
         ''; # impure file; see #12002
+        passthru = {
+          gitRepoUrl = urlFor "git";
+        };
       };
     };
   };
