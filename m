From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/48] git: 2.36.0 -> 2.36.2, fix CVE-2022-29187
Date: Fri, 19 Aug 2022 21:49:23 +0000
Message-ID: <187517.patch.3cce6754e2c2@nixpkgs.nixlore.dev>
In-Reply-To: <187517@nixpkgs.nixlore.dev>
References: <187517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187517/commits/3cce6754e2c209f7c6f2e552265b183e601ae5ee
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Advisory:
* https://github.com/git/git/security/advisories/GHSA-j342-m5hw-rr3v
* https://nvd.nist.gov/vuln/detail/CVE-2022-29187

Release notes:
* https://lwn.net/ml/git/xmqqczgqmv0f.fsf%40gitster.g/ (2.36.1)
* https://lwn.net/ml/git/xmqqv8s2fefi.fsf%40gitster.g/ (2.36.2 and
  related releases)

Our `master`-branch is not affected by this since we already have
`git-2.37.1` there since dd6f2768b17f7d81ee2398ca7b1cb789534778f2.

Since Nix uses `--git-dir` now for all `git -C` calls in libfetchers,
the entire `.git`-dir detection code-path which originally caused the
series of CVEs is never reached and thus this change is not expected to
break Nix (also, 2.37 with equivalent changes is already on `master` for
a while).
---
 .../version-management/git-and-tools/git/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
index c09de9968511..b93a1cb8aac5 100644
--- a/pkgs/applications/version-management/git-and-tools/git/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git/default.nix
@@ -26,7 +26,7 @@ assert sendEmailSupport -> perlSupport;
 assert svnSupport -> perlSupport;
 
 let
-  version = "2.36.0";
+  version = "2.36.2";
   svn = subversionClient.override { perlBindings = perlSupport; };
   gitwebPerlLibs = with perlPackages; [ CGI HTMLParser CGIFast FCGI FCGIProcManager HTMLTagCloud ];
 in
@@ -39,7 +39,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "https://www.kernel.org/pub/software/scm/git/git-${version}.tar.xz";
-    sha256 = "sha256-r16/wWWEZPXQ1For/YhMk1+2B6EMwCHZW8gHeIYcwdM=";
+    sha256 = "sha256-m//XQfuXYmvO23Q8nKIts67VT9Tjcen0Z2QE+ru1XPw=";
   };
 
   outputs = [ "out" ] ++ lib.optional withManual "doc";
