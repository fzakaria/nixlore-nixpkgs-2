From: =?utf-8?q?Milan_P=C3=A4ssler?= <mil@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] gitlab: 13.0.8 -> 13.0.9
Date: Fri, 25 Sep 2020 22:32:28 +0000
Message-ID: <98809.patch.347d3c418443@nixpkgs.nixlore.dev>
In-Reply-To: <98809@nixpkgs.nixlore.dev>
References: <98809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98809/commits/347d3c4184430a7adb767bd4ba60b9a47b268af0
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Security release: https://about.gitlab.com/releases/2020/07/06/critical-security-release-gitlab-13-1-3-released/

(cherry picked from commit f3a353f184977fc2891bc8e430fd06adc7491e9f)
---
 pkgs/applications/version-management/gitlab/data.json     | 8 ++++----
 .../version-management/gitlab/gitaly/default.nix          | 4 ++--
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/version-management/gitlab/data.json b/pkgs/applications/version-management/gitlab/data.json
index 8a50d70e612a..851853d808ca 100644
--- a/pkgs/applications/version-management/gitlab/data.json
+++ b/pkgs/applications/version-management/gitlab/data.json
@@ -1,11 +1,11 @@
 {
-  "version": "13.0.8",
-  "repo_hash": "0b0pwwbmvh0x5v27a7p3ixv4kpgylbvl6m4x2jl2w889wj1dhxd8",
+  "version": "13.0.9",
+  "repo_hash": "0rzby1q4vy59cs9ghnx29f6gflmz9114yh5yia0kdikiyky95rsx",
   "owner": "gitlab-org",
   "repo": "gitlab",
-  "rev": "v13.0.8-ee",
+  "rev": "v13.0.9-ee",
   "passthru": {
-    "GITALY_SERVER_VERSION": "13.0.8",
+    "GITALY_SERVER_VERSION": "13.0.9",
     "GITLAB_PAGES_VERSION": "1.18.0",
     "GITLAB_SHELL_VERSION": "13.2.0",
     "GITLAB_WORKHORSE_VERSION": "8.31.2"
diff --git a/pkgs/applications/version-management/gitlab/gitaly/default.nix b/pkgs/applications/version-management/gitlab/gitaly/default.nix
index 6ea260292dcf..ab5c3df3811c 100644
--- a/pkgs/applications/version-management/gitlab/gitaly/default.nix
+++ b/pkgs/applications/version-management/gitlab/gitaly/default.nix
@@ -19,14 +19,14 @@ let
       };
   };
 in buildGoPackage rec {
-  version = "13.0.8";
+  version = "13.0.9";
   pname = "gitaly";
 
   src = fetchFromGitLab {
     owner = "gitlab-org";
     repo = "gitaly";
     rev = "v${version}";
-    sha256 = "1ap3wl38qzqq4h6xkcx43hpnrnm43427v56y7375kvkk66flnpm6";
+    sha256 = "0bw3g1c3ji78grh6fs4qq64hq1s4z2da5f18zbkac41hkkqbf1in";
   };
 
   # Fix a check which assumes that hook files are writeable by their
