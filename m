From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/48] vim: 8.2.5172 -> 9.0.0115, fix CVE-2022-25{22,71,8{0,1},98}
Date: Fri, 19 Aug 2022 21:49:24 +0000
Message-ID: <187517.patch.52b416ab5a1b@nixpkgs.nixlore.dev>
In-Reply-To: <187517@nixpkgs.nixlore.dev>
References: <187517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187517/commits/52b416ab5a1b596429f7187a2e8088864d2eb77d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Security advisories:
* https://nvd.nist.gov/vuln/detail/CVE-2022-2522
* https://nvd.nist.gov/vuln/detail/CVE-2022-2571
* https://nvd.nist.gov/vuln/detail/CVE-2022-2580
* https://nvd.nist.gov/vuln/detail/CVE-2022-2581
* https://nvd.nist.gov/vuln/detail/CVE-2022-2598

I'm well-aware that this sounds like quite a big change, but:

* Each commit is a new release and a concept like release branches
  doesn't exist, so we cannot expect this to be fixed for 8.x.

* The commit which is tagged as 9.0.0000[1] isn't a breaking change, but
  states:

  >  release version 9.0
  >
  > Problem:    About time to release Vim 9.0.
  > Solution:   Update the version number everywhere.

  In other words, the big changes happened before. In fact, 8.2.5172 is
  the commit right before 9.0 and because 9.0 isn't a breaking commit,
  but only contains a changed release note, we technically have vim9
  already on 22.05.

[1] https://github.com/vim/vim/commit/eb49041875118be5fe60f07750c7c86cb26dccef
---
 pkgs/applications/editors/vim/common.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/common.nix b/pkgs/applications/editors/vim/common.nix
index a47dd56ea076..70993d2ccb96 100644
--- a/pkgs/applications/editors/vim/common.nix
+++ b/pkgs/applications/editors/vim/common.nix
@@ -1,12 +1,12 @@
 { lib, fetchFromGitHub }:
 rec {
-  version = "8.2.5172";
+  version = "9.0.0115";
 
   src = fetchFromGitHub {
     owner = "vim";
     repo = "vim";
     rev = "v${version}";
-    sha256 = "sha256-ycp9K7IpXBFLE9DV9/iQ+N1H7EMD/tP/KGv2VOXoDvE=";
+    sha256 = "sha256-McotjgjN+ze1jdaAxkdJGTqIIIuOlHENriHdMrYSf5w=";
   };
 
   enableParallelBuilding = true;
