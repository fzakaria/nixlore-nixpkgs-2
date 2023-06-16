From: "Yaya" <mak@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlab: 15.11.8 -> 15.11.9
Date: Fri, 16 Jun 2023 12:43:58 +0000
Message-ID: <238086.patch.6527d48ad656@nixpkgs.nixlore.dev>
In-Reply-To: <238086@nixpkgs.nixlore.dev>
References: <238086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238086/commits/6527d48ad656174f25342ec0cc27a1ba55e4c5ce
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://about.gitlab.com/releases/2023/06/15/gitlab-15-11-9-released/
---
 .../applications/version-management/gitlab/data.json | 12 ++++++------
 .../version-management/gitlab/gitaly/default.nix     |  4 ++--
 .../gitlab/gitlab-workhorse/default.nix              |  2 +-
 3 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/version-management/gitlab/data.json b/pkgs/applications/version-management/gitlab/data.json
index 236596b3b261..ebce8f0e5f92 100644
--- a/pkgs/applications/version-management/gitlab/data.json
+++ b/pkgs/applications/version-management/gitlab/data.json
@@ -1,14 +1,14 @@
 {
-  "version": "15.11.8",
-  "repo_hash": "sha256-gGXjZqpp1ByiE2g8dIjFZ/xSicoGQD4YKIqDG5P6GFE=",
+  "version": "15.11.9",
+  "repo_hash": "sha256-G8Z8EYEtsSg3MH4ILeX9m/WLmE+XbcgZsPMORcyIKKw=",
   "yarn_hash": "02ipm7agjy3c75df76c00k3qq5gpw3d876f6x91xnwizswsv9agb",
   "owner": "gitlab-org",
   "repo": "gitlab",
-  "rev": "v15.11.8-ee",
+  "rev": "v15.11.9-ee",
   "passthru": {
-    "GITALY_SERVER_VERSION": "15.11.8",
-    "GITLAB_PAGES_VERSION": "15.11.8",
+    "GITALY_SERVER_VERSION": "15.11.9",
+    "GITLAB_PAGES_VERSION": "15.11.9",
     "GITLAB_SHELL_VERSION": "14.18.0",
-    "GITLAB_WORKHORSE_VERSION": "15.11.8"
+    "GITLAB_WORKHORSE_VERSION": "15.11.9"
   }
 }
diff --git a/pkgs/applications/version-management/gitlab/gitaly/default.nix b/pkgs/applications/version-management/gitlab/gitaly/default.nix
index 9979f5db9337..229a7f7e5c10 100644
--- a/pkgs/applications/version-management/gitlab/gitaly/default.nix
+++ b/pkgs/applications/version-management/gitlab/gitaly/default.nix
@@ -11,7 +11,7 @@ let
     gemdir = ./.;
   };
 
-  version = "15.11.8";
+  version = "15.11.9";
   package_version = "v${lib.versions.major version}";
   gitaly_package = "gitlab.com/gitlab-org/gitaly/${package_version}";
 
@@ -22,7 +22,7 @@ let
       owner = "gitlab-org";
       repo = "gitaly";
       rev = "v${version}";
-      sha256 = "sha256-v/Vdz/tfOqAJugpofiAN20FufVylPYB/ldiAGkX6zJA=";
+      sha256 = "sha256-ISrSU2r+IUDBSdMhfbpO08fqhdlEtliyU6UHTkQ+koE=";
     };
 
     vendorSha256 = "sha256-gJelagGPogeCdJtRpj4RaYlqzZRhtU0EIhmj1aK4ZOk=";
diff --git a/pkgs/applications/version-management/gitlab/gitlab-workhorse/default.nix b/pkgs/applications/version-management/gitlab/gitlab-workhorse/default.nix
index 0383a78a9b5a..79eb0d4dd574 100644
--- a/pkgs/applications/version-management/gitlab/gitlab-workhorse/default.nix
+++ b/pkgs/applications/version-management/gitlab/gitlab-workhorse/default.nix
@@ -5,7 +5,7 @@ in
 buildGoModule rec {
   pname = "gitlab-workhorse";
 
-  version = "15.11.8";
+  version = "15.11.9";
 
   src = fetchFromGitLab {
     owner = data.owner;
