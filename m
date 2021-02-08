From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] doc: improve documentation for specialised fetchers
Date: Mon, 08 Feb 2021 18:27:29 +0000
Message-ID: <112425.patch.b2aecb8a3a18@nixpkgs.nixlore.dev>
In-Reply-To: <112425@nixpkgs.nixlore.dev>
References: <112425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112425/commits/b2aecb8a3a1834ad1ed7e17f8b16e5dcd86804ea
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"The arguments expected are very similar to fetchFromGitHub above."
was not very good documentation, especially since every function that
said this differed from fetchFromGitHub in important ways that weren't
documented at all.

It makes a lot more sense to have seperate parameter listings for each
function, since the set of parameters each function takes is
completely different.  Additionally, proper lists of parameters are
much easier to read at a glance than a single long paragraph
describing each one in turn, as fetchFromGitHub used to have.
---
 doc/builders/fetchers.chapter.md | 127 +++++++++++++++++++++++++++++--
 1 file changed, 121 insertions(+), 6 deletions(-)

diff --git a/doc/builders/fetchers.chapter.md b/doc/builders/fetchers.chapter.md
index d4cab056c70b..743f8271d92d 100644
--- a/doc/builders/fetchers.chapter.md
+++ b/doc/builders/fetchers.chapter.md
@@ -47,24 +47,139 @@ A number of fetcher functions wrap part of `fetchurl` and `fetchzip`. They are m
 
 ## `fetchFromGitHub`
 
-`fetchFromGitHub` expects four arguments. `owner` is a string corresponding to the GitHub user or organization that controls this repository. `repo` corresponds to the name of the software repository. These are located at the top of every GitHub HTML page as `owner`/`repo`. `rev` corresponds to the Git commit hash or tag (e.g `v1.0`) that will be downloaded from Git. Finally, `sha256` corresponds to the hash of the extracted directory. Again, other hash algorithms are also available but `sha256` is currently preferred.
+Fetch a Git repository from [GitHub](https://github.com/).
+GitHub repository URLs are in the format `https://{githubBase}/{owner}/{repo}`.
+
+### Required arguments
+
+`owner`
+
+: GitHub user or organization that controls this repository.
+
+`repo`
+
+: Name of the repository.
+
+`rev`
+
+: Git commit hash or tag (e.g. v1.0) to fetch.
+
+`sha256`
+
+: Hash of the extracted directory.
+
+### Optional arguments
+
+`private`
+
+: If set to `true` the nix build process (nix-daemon in multi-user
+  mode) authenticate with GitHub using the `USERNAME` and `PASSWORD`
+  variables in its environment.
+
+`githubBase`
+
+: GitHub domain name.  Defaults to `github.com`, but can be overridden
+  for GitHub Enterprise repositories.
 
 ## `fetchFromGitLab`
 
-This is used with GitLab repositories. The arguments expected are very similar to fetchFromGitHub above.
+Fetch a Git repository from [GitLab](https://gitlab.com/).
+GitLab repository URLs are in the format `https://{domain}/{owner}/{repo}` or
+`https://{domain}/{owner}/{group}/{repo}`.
+
+### Required arguments
+
+`owner`
+
+: GitLab user or organization that controls this repository.
+
+`repo`
+
+: Name of the repository.
+
+`rev`
+
+: Git commit hash or tag (e.g. v1.0) to fetch.
+
+`sha256`
+
+: Hash of the extracted directory.
+
+### Optional arguments
+
+`group`
+
+: GitLab [group](https://docs.gitlab.com/ee/user/group/) the
+  repository is under.
+
+`domain`
+
+: Domain name of this GitLab instance.  Defaults to `gitlab.com`.
 
 ## `fetchFromGitiles`
 
-This is used with Gitiles repositories. The arguments expected are similar to fetchgit.
+This is used with [Gitiles](https://gerrit.googlesource.com/gitiles/)
+repositories. The arguments expected are similar to `fetchgit`.
 
 ## `fetchFromBitbucket`
 
-This is used with BitBucket repositories. The arguments expected are very similar to fetchFromGitHub above.
+Fetch a Git repository from [BitBucket](https://bitbucket.org/).
+Bitbucket repository URLs are in the format
+`https://bitbucket.org/{owner}/{repo}`.
+
+### Required arguments
+
+`owner`
+
+: BitBucket user or team that controls this repository.
+
+`repo`
+
+: Name of the repository.
+
+`rev`
+
+: Git commit hash or tag (e.g. v1.0) to fetch.
+
+`sha256`
+
+: Hash of the extracted directory.
 
 ## `fetchFromSavannah`
 
-This is used with Savannah repositories. The arguments expected are very similar to fetchFromGitHub above.
+Fetch a Git repository from [GNU Savannah](https://savannah.gnu.org/).
+Savannah URLs are in the format
+`https://git.savannah.gnu.org/cgit/{path}.git`.
+
+### Required arguments
+
+`repo`
+
+: Path of the repository.
+
+`rev`
+
+: Git commit hash or tag (e.g. v1.0) to fetch.
+
+`sha256`
+
+: Hash of the extracted directory.
 
 ## `fetchFromRepoOrCz`
 
-This is used with repo.or.cz repositories. The arguments expected are very similar to fetchFromGitHub above.
+Fetch a Git repository from [repo.or.cz](https://repo.or.cz/).
+repo.or.cz URLs are in the format `https://repo.or.cz/{repo}.git`.
+
+### Required arguments
+
+`repo`
+
+: Path of the repository.
+
+`rev`
+
+: Git commit hash or tag (e.g. v1.0) to fetch.
+
+`sha256`
+
+: Hash of the extracted directory.
