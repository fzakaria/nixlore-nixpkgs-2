From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bcachefs: 2023-06-28 -> 2023-09-22
Date: Fri, 29 Sep 2023 12:23:26 +0000
Message-ID: <256638.c1740806870@nixpkgs.nixlore.dev>
In-Reply-To: <256638@nixpkgs.nixlore.dev>
References: <256638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256638#issuecomment-1740806870
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing with this diff on rebased upstream/master to allow for tracking the commit date.
Will let you know when it's done.
```diff
diff --git a/pkgs/os-specific/linux/kernel/bcachefs.json b/pkgs/os-specific/linux/kernel/bcachefs.json
index 852ca219efa2..09f7ea2febaa 100644
--- a/pkgs/os-specific/linux/kernel/bcachefs.json
+++ b/pkgs/os-specific/linux/kernel/bcachefs.json
@@ -1,4 +1,5 @@
 {
   "diffHash": "sha256-BmXd/5Hn/xr7gNFp6BsBMG2XeKFlPGxv66IQ8DEwh5k=",
-  "commit": "4d2faeb4fb58c389dc9f76b8d5ae991ef4497e04"
+  "commit": "4d2faeb4fb58c389dc9f76b8d5ae991ef4497e04",
+  "date": "2023-09-28"
 }
diff --git a/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix b/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix
index f4fc5361003d..18af0f55bd74 100644
--- a/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix
+++ b/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix
@@ -2,7 +2,6 @@
 , stdenv
 , fetchpatch
 , kernel
-, commitDate ? "2023-06-28"
 # bcachefs-tools stores the expected-revision in:
 #   https://evilpiepirate.org/git/bcachefs-tools.git/tree/.bcachefs_revision
 # but this does not means that it'll be the latest-compatible revision
@@ -18,7 +17,7 @@ in
 
 # NOTE: bcachefs-tools should be updated simultaneously to preserve compatibility
 (kernel.override ( args // {
-  version = "${kernel.version}-bcachefs-unstable-${commitDate}";
+  version = "${kernel.version}-bcachefs-unstable-${version.date}";
 
   extraMeta = {
     branch = "master";
diff --git a/pkgs/os-specific/linux/kernel/update-bchfs.sh b/pkgs/os-specific/linux/kernel/update-bchfs.sh
index 7d54c9274587..30135da9a2d3 100755
--- a/pkgs/os-specific/linux/kernel/update-bchfs.sh
+++ b/pkgs/os-specific/linux/kernel/update-bchfs.sh
@@ -11,4 +11,10 @@ COMMIT=$(git ls-remote $URL_BASE HEAD | awk '{ print $1; }')
 
 URL="$URL_BASE/rawdiff/?id=${COMMIT}&id2=v${VERSION}"
 
-nix store prefetch-file --name bcachefs-${COMMIT}.diff --json $URL |  jq --arg c "$COMMIT" '{diffHash: .hash, commit: $c}' > bcachefs.json
+rm -rf bcachefs.git
+git clone --depth=1 --bare $URL_BASE
+
+DATE=$(git --git-dir=bcachefs.git log --date=short --pretty=format:%ad HEAD)
+rm -rf bcachefs.git
+
+nix store prefetch-file --name bcachefs-${COMMIT}.diff --json $URL |  jq --arg c "$COMMIT" --arg date $DATE '{diffHash: .hash, commit: $c, date: $date}' > bcachefs.json

```
