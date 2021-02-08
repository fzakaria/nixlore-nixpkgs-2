From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchFromBitbucket: remove hack for Mercurial
Date: Mon, 08 Feb 2021 18:26:14 +0000
Message-ID: <112424.patch.d586d24f7ae1@nixpkgs.nixlore.dev>
In-Reply-To: <112424@nixpkgs.nixlore.dev>
References: <112424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112424/commits/d586d24f7ae18355f6a0ededfe62bebb6ad0e5df
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bitbucket deleted all its Mercurial repositories, so presumably this
doesn't do anything any more.
---
 pkgs/build-support/fetchbitbucket/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/build-support/fetchbitbucket/default.nix b/pkgs/build-support/fetchbitbucket/default.nix
index a99f72e9eaa7..e6e40c4379bb 100644
--- a/pkgs/build-support/fetchbitbucket/default.nix
+++ b/pkgs/build-support/fetchbitbucket/default.nix
@@ -6,5 +6,4 @@
   inherit name;
   url = "https://bitbucket.org/${owner}/${repo}/get/${rev}.tar.gz";
   meta.homepage = "https://bitbucket.org/${owner}/${repo}/";
-  extraPostFetch = ''rm -f "$out"/.hg_archival.txt''; # impure file; see #12002
 } // removeAttrs args [ "owner" "repo" "rev" ]) // { inherit rev; }
