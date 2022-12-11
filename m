From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitAndTools: concentrate them inside git-and-tools
Date: Sun, 11 Dec 2022 23:09:04 +0000
Message-ID: <205691.patch.65fd4cfc9709@nixpkgs.nixlore.dev>
In-Reply-To: <205691@nixpkgs.nixlore.dev>
References: <205691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205691/commits/65fd4cfc9709572ebcf68802029724ab32061cae
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use inherit to bring them to top-level.
---
 .../git-and-tools/default.nix                 | 393 +++++++++++++
 pkgs/top-level/all-packages.nix               | 528 +++++-------------
 2 files changed, 541 insertions(+), 380 deletions(-)
 create mode 100644 pkgs/applications/version-management/git-and-tools/default.nix

diff --git a/pkgs/applications/version-management/git-and-tools/default.nix b/pkgs/applications/version-management/git-and-tools/default.nix
new file mode 100644
index 000000000000..0ac7ce77fced
--- /dev/null
+++ b/pkgs/applications/version-management/git-and-tools/default.nix
@@ -0,0 +1,393 @@
+{ lib, pkgs }:
+
+lib.makeScope pkgs.newScope (self:
+  let
+    inherit (self) stdenv callPackage lowPrio
+      darwin libsForQt5 haskellPackages perlPackages python3Packages;
+  in {
+
+    git = callPackage ./git {
+      inherit (darwin.apple_sdk.frameworks) CoreServices Security;
+      perlLibs = [perlPackages.LWP perlPackages.URI perlPackages.TermReadKey];
+      smtpPerlLibs = [
+        perlPackages.libnet perlPackages.NetSMTPSSL
+        perlPackages.IOSocketSSL perlPackages.NetSSLeay
+        perlPackages.AuthenSASL perlPackages.DigestHMAC
+      ];
+    };
+
+    # The full-featured Git.
+    gitFull = self.git.override {
+      svnSupport = true;
+      guiSupport = true;
+      sendEmailSupport = true;
+      withSsh = true;
+      withLibsecret = !stdenv.isDarwin;
+    };
+
+    # Git with SVN support, but without GUI.
+    gitSVN = lowPrio (self.git.override { svnSupport = true; });
+
+    git-doc = lib.addMetaAttrs {
+      description = "Additional documentation for Git";
+      longDescription = ''
+        This package contains additional documentation (HTML and text files)
+        that is referenced in the man pages of Git.
+      '';
+    } self.gitFull.doc;
+
+    gitMinimal = self.git.override {
+      withManual = false;
+      pythonSupport = false;
+      perlSupport = false;
+      withpcre2 = false;
+    };
+
+    bfg-repo-cleaner = callPackage ./bfg-repo-cleaner { };
+
+    bit = callPackage ./bit { };
+
+    bitbucket-server-cli = callPackage ./bitbucket-server-cli { };
+
+    bump2version = python3Packages.callPackage ./bump2version { };
+
+    cgit = callPackage ./cgit { };
+
+    cgit-pink = callPackage ./cgit/pink.nix { };
+
+    conform = callPackage ./conform { };
+
+    darcs-to-git = callPackage ./darcs-to-git { };
+
+    delta = callPackage ./delta {
+      inherit (darwin.apple_sdk.frameworks) DiskArbitration Foundation Security;
+    };
+
+    diff-so-fancy = callPackage ./diff-so-fancy { };
+
+    gex = callPackage ./gex { };
+
+    gfold = callPackage ./gfold {
+      inherit (darwin.apple_sdk.frameworks) Security;
+    };
+
+    gita = python3Packages.callPackage ./gita { };
+
+    gitoxide = callPackage ./gitoxide {
+      inherit (darwin.apple_sdk.frameworks) Security SystemConfiguration;
+    };
+
+    gg-scm = callPackage ./gg { };
+
+    github-cli = self.gh;
+    gh = callPackage ./gh { };
+
+    ghorg = callPackage ./ghorg { };
+
+    ghq = callPackage ./ghq { };
+
+    ghr = callPackage ./ghr { };
+
+    git-absorb = callPackage ./git-absorb {
+      inherit (darwin.apple_sdk.frameworks) Security;
+    };
+
+    git-aggregator = callPackage ./git-aggregator { };
+
+    git-annex-metadata-gui = libsForQt5.callPackage ./git-annex-metadata-gui {
+      inherit (python3Packages) buildPythonApplication pyqt5 git-annex-adapter;
+    };
+
+    git-annex-remote-dbx = callPackage ./git-annex-remote-dbx {
+      inherit (python3Packages)
+        buildPythonApplication
+        fetchPypi
+        dropbox
+        annexremote
+        humanfriendly;
+    };
+
+    git-annex-remote-googledrive = callPackage ./git-annex-remote-googledrive {
+      inherit (python3Packages)
+        buildPythonApplication
+        fetchPypi
+        annexremote
+        drivelib
+        gitpython
+        tenacity
+        humanfriendly;
+    };
+
+    git-annex-remote-rclone = callPackage ./git-annex-remote-rclone { };
+
+    git-annex-utils = callPackage ./git-annex-utils { };
+
+    git-appraise = callPackage ./git-appraise { };
+
+    git-backup = callPackage ./git-backup {
+      openssl = self.openssl_1_1;
+      inherit (darwin.apple_sdk.frameworks) Security;
+    };
+
+    git-big-picture = callPackage ./git-big-picture { };
+
+    git-branchless = callPackage ./git-branchless {
+      inherit (darwin.apple_sdk.frameworks) Security SystemConfiguration;
+    };
+
+    git-bug = callPackage ./git-bug { };
+
+    git-chglog = callPackage ./git-chglog { };
+
+    git-cinnabar = callPackage ./git-cinnabar {
+      inherit (darwin.apple_sdk.frameworks) CoreServices;
+    };
+
+    git-cliff = callPackage ./git-cliff {
+      inherit (darwin.apple_sdk.frameworks) Security;
+    };
+
+    git-codeowners = callPackage ./git-codeowners { };
+
+    git-codereview = callPackage ./git-codereview { };
+
+    git-cola = callPackage ./git-cola { };
+
+    git-crecord = callPackage ./git-crecord { };
+
+    git-credential-1password = callPackage ./git-credential-1password { };
+
+    git-credential-keepassxc = callPackage ./git-credential-keepassxc {
+      inherit (darwin.apple_sdk.frameworks) DiskArbitration Foundation;
+    };
+
+    git-crypt = callPackage ./git-crypt { };
+
+    git-delete-merged-branches = callPackage ./git-delete-merged-branches { };
+
+    git-extras = callPackage ./git-extras { };
+
+    git-fame = callPackage ./git-fame { };
+
+    git-fast-export = callPackage ./fast-export { };
+
+    git-fire = callPackage ./git-fire { };
+
+    git-ftp = callPackage ./git-ftp { };
+
+    git-gone = callPackage ./git-gone {
+      inherit (darwin.apple_sdk.frameworks) Security;
+    };
+
+    git-hound = callPackage ./git-hound { };
+
+    git-hub = callPackage ./git-hub { };
+
+    git-ignore = callPackage ./git-ignore { };
+
+    git-imerge = python3Packages.callPackage ./git-imerge { };
+
+    git-interactive-rebase-tool = callPackage ./git-interactive-rebase-tool {
+      inherit (darwin.apple_sdk.frameworks) Security;
+    };
+
+    git-lfs = lowPrio (callPackage ./git-lfs { });
+
+    git-my = callPackage ./git-my { };
+
+    git-machete = python3Packages.callPackage ./git-machete { };
+
+    git-nomad = callPackage ./git-nomad {
+      inherit (darwin.apple_sdk.frameworks) SystemConfiguration;
+    };
+
+    git-octopus = callPackage ./git-octopus { };
+
+    git-open = callPackage ./git-open { };
+
+    git-privacy = callPackage ./git-privacy { };
+
+    git-publish = python3Packages.callPackage ./git-publish { };
+
+    git-quick-stats = callPackage ./git-quick-stats { };
+
+    git-quickfix = callPackage ./git-quickfix {
+      inherit (darwin.apple_sdk.frameworks) Security SystemConfiguration;
+    };
+
+    git-radar = callPackage ./git-radar { };
+
+    git-recent = callPackage ./git-recent {
+      util-linux =
+        if stdenv.isLinux
+        then self.util-linuxMinimal
+        else self.util-linux;
+    };
+
+    git-remote-codecommit = python3Packages.callPackage ./git-remote-codecommit { };
+
+    gitRepo = self.git-repo;
+    git-repo = callPackage ./git-repo { };
+
+    git-repo-updater = python3Packages.callPackage ./git-repo-updater { };
+
+    git-review = python3Packages.callPackage ./git-review { };
+
+    git-remote-gcrypt = callPackage ./git-remote-gcrypt { };
+
+    git-remote-hg = callPackage ./git-remote-hg { };
+
+    git-reparent = callPackage ./git-reparent { };
+
+    git-secret = callPackage ./git-secret { };
+
+    git-secrets = callPackage ./git-secrets { };
+
+    git-series = callPackage ./git-series {
+      openssl = self.openssl_1_1;
+    };
+
+    git-sizer = callPackage ./git-sizer { };
+
+    git-standup = callPackage ./git-standup { };
+
+    git-stree = callPackage ./git-stree { };
+
+    git-subrepo = callPackage ./git-subrepo { };
+
+    git-subset = callPackage ./git-subset {
+      openssl = self.openssl_1_1;
+      inherit (darwin.apple_sdk.frameworks) Security;
+    };
+
+    git-subtrac = callPackage ./git-subtrac { };
+
+    git-sync = callPackage ./git-sync { };
+
+    git-team = callPackage ./git-team { };
+
+    git-test = callPackage ./git-test { };
+
+    git-town = callPackage ./git-town { };
+
+    git-trim = callPackage ./git-trim {
+      openssl = self.openssl_1_1;
+      inherit (darwin.apple_sdk.frameworks) Security;
+    };
+
+    git-up = callPackage ./git-up {
+      pythonPackages = python3Packages;
+    };
+
+    git-vanity-hash = callPackage ./git-vanity-hash { };
+
+    git-vendor = callPackage ./git-vendor { };
+
+    git-when-merged = callPackage ./git-when-merged { };
+
+    git-workspace = callPackage ./git-workspace {
+      inherit (darwin.apple_sdk.frameworks) Security;
+    };
+
+    git2cl = callPackage ./git2cl { };
+
+    gitbatch = callPackage ./gitbatch { };
+
+    gitflow = callPackage ./gitflow { };
+
+    gitfs = callPackage ../tools/filesystems/gitfs { };
+
+    gitless = callPackage ./gitless { };
+
+    gitlint = python3Packages.callPackage ./gitlint { };
+
+    gitls = callPackage ./gitls { };
+
+    gitmux = callPackage ./gitmux { };
+
+    gitnuro = callPackage ./gitnuro { };
+
+    gitsign = callPackage ./gitsign { };
+
+    gitstats = callPackage ./gitstats { };
+
+    gitstatus = callPackage ./gitstatus { };
+
+    gitty = callPackage ./gitty { };
+
+    gitui = callPackage ./gitui {
+      inherit (darwin.apple_sdk.frameworks) Security AppKit;
+    };
+
+    gitweb = callPackage ./gitweb { };
+
+    glab = callPackage ./glab { };
+
+    glitter = callPackage ./glitter { };
+
+    gst = callPackage ./gst { };
+
+    hub = callPackage ./hub { };
+
+    hut = callPackage ./hut { };
+
+    josh = callPackage ./josh { };
+
+    lab = callPackage ./lab { };
+
+    lefthook = callPackage ./lefthook { };
+
+    legit = callPackage ./legit { };
+
+    lucky-commit = callPackage ./lucky-commit {
+      inherit (darwin.apple_sdk.frameworks) OpenCL;
+    };
+
+    pass-git-helper = python3Packages.callPackage ./pass-git-helper { };
+
+    qgit = qt5.callPackage ./qgit { };
+
+    radicle-cli = callPackage ./radicle-cli {
+      inherit (darwin) DarwinTools;
+      inherit (darwin.apple_sdk.frameworks) AppKit;
+    };
+
+    radicle-upstream = callPackage ./radicle-upstream { };
+
+    rs-git-fsmonitor = callPackage ./rs-git-fsmonitor { };
+
+    scmpuff = callPackage ./scmpuff { };
+
+    stgit = callPackage ./stgit { };
+
+    subgit = callPackage ./subgit { };
+
+    svn-all-fast-export = libsForQt5.callPackage ./svn-all-fast-export { };
+
+    svn2git = callPackage ./svn2git {
+      git = self.gitSVN;
+    };
+
+    thicket = callPackage ./thicket { };
+
+    tig = callPackage ./tig {
+      readline = self.readline81;
+    };
+
+    top-git = callPackage ./topgit { };
+
+    transcrypt = callPackage ./transcrypt { };
+
+    inherit (haskellPackages) git-annex;
+
+    inherit (haskellPackages) git-brunch;
+
+    git-autofixup = perlPackages.GitAutofixup;
+
+    ghrepo-stats = with python3Packages; toPythonApplication ghrepo-stats;
+
+    git-filter-repo = with python3Packages; toPythonApplication git-filter-repo;
+
+    git-revise = with python3Packages; toPythonApplication git-revise;
+  }
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 735a87091a49..1e15c450435c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1533,386 +1533,154 @@ with pkgs;
 
   ### APPLICATIONS/VERSION-MANAGEMENT/GIT-AND-TOOLS
 
-  git = callPackage ../applications/version-management/git-and-tools/git {
-    inherit (darwin.apple_sdk.frameworks) CoreServices Security;
-    perlLibs = [perlPackages.LWP perlPackages.URI perlPackages.TermReadKey];
-    smtpPerlLibs = [
-      perlPackages.libnet perlPackages.NetSMTPSSL
-      perlPackages.IOSocketSSL perlPackages.NetSSLeay
-      perlPackages.AuthenSASL perlPackages.DigestHMAC
-    ];
-  };
-
-  # The full-featured Git.
-  gitFull = git.override {
-    svnSupport = true;
-    guiSupport = true;
-    sendEmailSupport = true;
-    withSsh = true;
-    withLibsecret = !stdenv.isDarwin;
-  };
-
-  # Git with SVN support, but without GUI.
-  gitSVN = lowPrio (git.override { svnSupport = true; });
-
-  git-doc = lib.addMetaAttrs {
-    description = "Additional documentation for Git";
-    longDescription = ''
-      This package contains additional documentation (HTML and text files) that
-      is referenced in the man pages of Git.
-    '';
-  } gitFull.doc;
-
-  gitMinimal = git.override {
-    withManual = false;
-    pythonSupport = false;
-    perlSupport = false;
-    withpcre2 = false;
-  };
-
-  bfg-repo-cleaner = callPackage ../applications/version-management/git-and-tools/bfg-repo-cleaner { };
-
-  bit = callPackage ../applications/version-management/git-and-tools/bit { };
-
-  bitbucket-server-cli = callPackage ../applications/version-management/git-and-tools/bitbucket-server-cli { };
-
-  bump2version = python3Packages.callPackage ../applications/version-management/git-and-tools/bump2version { };
-
-  cgit = callPackage ../applications/version-management/git-and-tools/cgit { };
-
-  cgit-pink = callPackage ../applications/version-management/git-and-tools/cgit/pink.nix { };
-
-  conform = callPackage ../applications/version-management/git-and-tools/conform { };
-
-  darcs-to-git = callPackage ../applications/version-management/git-and-tools/darcs-to-git { };
-
-  delta = callPackage ../applications/version-management/git-and-tools/delta {
-    inherit (darwin.apple_sdk.frameworks) DiskArbitration Foundation Security;
-  };
-
-  diff-so-fancy = callPackage ../applications/version-management/git-and-tools/diff-so-fancy { };
-
-  gex = callPackage ../applications/version-management/git-and-tools/gex { };
-
-  gfold = callPackage ../applications/version-management/git-and-tools/gfold {
-    inherit (darwin.apple_sdk.frameworks) Security;
-  };
-
-  gita = python3Packages.callPackage ../applications/version-management/git-and-tools/gita { };
-
-  gitoxide = callPackage ../applications/version-management/git-and-tools/gitoxide {
-    inherit (darwin.apple_sdk.frameworks) Security SystemConfiguration;
-  };
-
-  gg-scm = callPackage ../applications/version-management/git-and-tools/gg { };
-
-  github-cli = gh;
-  gh = callPackage ../applications/version-management/git-and-tools/gh { };
-
-  ghorg = callPackage ../applications/version-management/git-and-tools/ghorg { };
-
-  ghq = callPackage ../applications/version-management/git-and-tools/ghq { };
-
-  ghr = callPackage ../applications/version-management/git-and-tools/ghr { };
-
-  git-absorb = callPackage ../applications/version-management/git-and-tools/git-absorb {
-    inherit (darwin.apple_sdk.frameworks) Security;
-  };
-
-  git-aggregator = callPackage ../applications/version-management/git-and-tools/git-aggregator { };
-
-  git-annex-metadata-gui = libsForQt5.callPackage ../applications/version-management/git-and-tools/git-annex-metadata-gui {
-    inherit (python3Packages) buildPythonApplication pyqt5 git-annex-adapter;
-  };
-
-  git-annex-remote-dbx = callPackage ../applications/version-management/git-and-tools/git-annex-remote-dbx {
-    inherit (python3Packages)
-    buildPythonApplication
-    fetchPypi
-    dropbox
-    annexremote
-    humanfriendly;
-  };
-
-  git-annex-remote-googledrive = callPackage ../applications/version-management/git-and-tools/git-annex-remote-googledrive {
-    inherit (python3Packages)
-    buildPythonApplication
-    fetchPypi
-    annexremote
-    drivelib
-    gitpython
-    tenacity
-    humanfriendly;
-  };
-
-  git-annex-remote-rclone = callPackage ../applications/version-management/git-and-tools/git-annex-remote-rclone { };
-
-  git-annex-utils = callPackage ../applications/version-management/git-and-tools/git-annex-utils { };
-
-  git-appraise = callPackage ../applications/version-management/git-and-tools/git-appraise { };
-
-  git-backup = callPackage ../applications/version-management/git-and-tools/git-backup {
-    openssl = openssl_1_1;
-    inherit (darwin.apple_sdk.frameworks) Security;
-  };
-
-  git-big-picture = callPackage ../applications/version-management/git-and-tools/git-big-picture { };
-
-  git-branchless = callPackage ../applications/version-management/git-and-tools/git-branchless {
-    inherit (darwin.apple_sdk.frameworks) Security SystemConfiguration;
-  };
-
-  git-bug = callPackage ../applications/version-management/git-and-tools/git-bug { };
-
-  git-chglog = callPackage ../applications/version-management/git-and-tools/git-chglog { };
-
-  git-cinnabar = callPackage ../applications/version-management/git-and-tools/git-cinnabar {
-    inherit (darwin.apple_sdk.frameworks) CoreServices;
-  };
-
-  git-cliff = callPackage ../applications/version-management/git-and-tools/git-cliff {
-    inherit (darwin.apple_sdk.frameworks) Security;
-  };
-
-  git-codeowners = callPackage ../applications/version-management/git-and-tools/git-codeowners { };
-
-  git-codereview = callPackage ../applications/version-management/git-and-tools/git-codereview { };
-
-  git-cola = callPackage ../applications/version-management/git-and-tools/git-cola { };
-
-  git-crecord = callPackage ../applications/version-management/git-and-tools/git-crecord { };
-
-  git-credential-1password = callPackage ../applications/version-management/git-and-tools/git-credential-1password { };
-
-  git-credential-keepassxc = callPackage ../applications/version-management/git-and-tools/git-credential-keepassxc {
-    inherit (darwin.apple_sdk.frameworks) DiskArbitration Foundation;
-  };
-
-  git-crypt = callPackage ../applications/version-management/git-and-tools/git-crypt { };
-
-  git-delete-merged-branches = callPackage ../applications/version-management/git-and-tools/git-delete-merged-branches { };
-
-  git-extras = callPackage ../applications/version-management/git-and-tools/git-extras { };
-
-  git-fame = callPackage ../applications/version-management/git-and-tools/git-fame { };
-
-  git-fast-export = callPackage ../applications/version-management/git-and-tools/fast-export { };
-
-  git-fire = callPackage ../applications/version-management/git-and-tools/git-fire { };
-
-  git-ftp = callPackage ../applications/version-management/git-and-tools/git-ftp { };
-
-  git-gone = callPackage ../applications/version-management/git-and-tools/git-gone {
-    inherit (darwin.apple_sdk.frameworks) Security;
-  };
-
-  git-hound = callPackage ../applications/version-management/git-and-tools/git-hound { };
-
-  git-hub = callPackage ../applications/version-management/git-and-tools/git-hub { };
-
-  git-ignore = callPackage ../applications/version-management/git-and-tools/git-ignore { };
-
-  git-imerge = python3Packages.callPackage ../applications/version-management/git-and-tools/git-imerge { };
-
-  git-interactive-rebase-tool = callPackage ../applications/version-management/git-and-tools/git-interactive-rebase-tool {
-    inherit (darwin.apple_sdk.frameworks) Security;
-  };
-
-  git-lfs = lowPrio (callPackage ../applications/version-management/git-and-tools/git-lfs { });
-
-  git-my = callPackage ../applications/version-management/git-and-tools/git-my { };
-
-  git-machete = python3Packages.callPackage ../applications/version-management/git-and-tools/git-machete { };
-
-  git-nomad = callPackage ../applications/version-management/git-and-tools/git-nomad {
-    inherit (darwin.apple_sdk.frameworks) SystemConfiguration;
-  };
-
-  git-octopus = callPackage ../applications/version-management/git-and-tools/git-octopus { };
-
-  git-open = callPackage ../applications/version-management/git-and-tools/git-open { };
-
-  git-privacy = callPackage ../applications/version-management/git-and-tools/git-privacy { };
-
-  git-publish = python3Packages.callPackage ../applications/version-management/git-and-tools/git-publish { };
-
-  git-quick-stats = callPackage ../applications/version-management/git-and-tools/git-quick-stats { };
-
-  git-quickfix = callPackage ../applications/version-management/git-and-tools/git-quickfix {
-    inherit (darwin.apple_sdk.frameworks) Security SystemConfiguration;
-  };
-
-  git-radar = callPackage ../applications/version-management/git-and-tools/git-radar { };
-
-  git-recent = callPackage ../applications/version-management/git-and-tools/git-recent {
-    util-linux = if stdenv.isLinux then util-linuxMinimal else util-linux;
-  };
-
-  git-remote-codecommit = python3Packages.callPackage ../applications/version-management/git-and-tools/git-remote-codecommit { };
-
-  gitRepo = git-repo;
-  git-repo = callPackage ../applications/version-management/git-and-tools/git-repo { };
-
-  git-repo-updater = python3Packages.callPackage ../applications/version-management/git-and-tools/git-repo-updater { };
-
-  git-review = python3Packages.callPackage ../applications/version-management/git-and-tools/git-review { };
-
-  git-remote-gcrypt = callPackage ../applications/version-management/git-and-tools/git-remote-gcrypt { };
-
-  git-remote-hg = callPackage ../applications/version-management/git-and-tools/git-remote-hg { };
-
-  git-reparent = callPackage ../applications/version-management/git-and-tools/git-reparent { };
-
-  git-secret = callPackage ../applications/version-management/git-and-tools/git-secret { };
-
-  git-secrets = callPackage ../applications/version-management/git-and-tools/git-secrets { };
-
-  git-series = callPackage ../applications/version-management/git-and-tools/git-series {
-    openssl = openssl_1_1;
-  };
-
-  git-sizer = callPackage ../applications/version-management/git-and-tools/git-sizer { };
-
-  git-standup = callPackage ../applications/version-management/git-and-tools/git-standup { };
-
-  git-stree = callPackage ../applications/version-management/git-and-tools/git-stree { };
-
-  git-subrepo = callPackage ../applications/version-management/git-and-tools/git-subrepo { };
-
-  git-subset = callPackage ../applications/version-management/git-and-tools/git-subset {
-    openssl = openssl_1_1;
-    inherit (darwin.apple_sdk.frameworks) Security;
-  };
-
-  git-subtrac = callPackage ../applications/version-management/git-and-tools/git-subtrac { };
-
-  git-sync = callPackage ../applications/version-management/git-and-tools/git-sync { };
-
-  git-team = callPackage ../applications/version-management/git-and-tools/git-team { };
-
-  git-test = callPackage ../applications/version-management/git-and-tools/git-test { };
-
-  git-town = callPackage ../applications/version-management/git-and-tools/git-town { };
-
-  git-trim = callPackage ../applications/version-management/git-and-tools/git-trim {
-    openssl = openssl_1_1;
-    inherit (darwin.apple_sdk.frameworks) Security;
-  };
-
-  git-up = callPackage ../applications/version-management/git-and-tools/git-up {
-    pythonPackages = python3Packages;
-  };
-
-  git-vanity-hash = callPackage ../applications/version-management/git-and-tools/git-vanity-hash { };
-
-  git-vendor = callPackage ../applications/version-management/git-and-tools/git-vendor { };
-
-  git-when-merged = callPackage ../applications/version-management/git-and-tools/git-when-merged { };
-
-  git-workspace = callPackage ../applications/version-management/git-and-tools/git-workspace {
-    inherit (darwin.apple_sdk.frameworks) Security;
-  };
-
-  git2cl = callPackage ../applications/version-management/git-and-tools/git2cl { };
-
-  gitbatch = callPackage ../applications/version-management/git-and-tools/gitbatch { };
-
-  gitflow = callPackage ../applications/version-management/git-and-tools/gitflow { };
-
-  gitfs = callPackage ../tools/filesystems/gitfs { };
-
-  gitless = callPackage ../applications/version-management/git-and-tools/gitless { };
-
-  gitlint = python3Packages.callPackage ../applications/version-management/git-and-tools/gitlint { };
-
-  gitls = callPackage ../applications/version-management/git-and-tools/gitls { };
-
-  gitmux = callPackage ../applications/version-management/git-and-tools/gitmux { };
-
-  gitnuro = callPackage ../applications/version-management/git-and-tools/gitnuro { };
-
-  gitsign = callPackage ../applications/version-management/git-and-tools/gitsign { };
-
-  gitstats = callPackage ../applications/version-management/git-and-tools/gitstats { };
-
-  gitstatus = callPackage ../applications/version-management/git-and-tools/gitstatus { };
-
-  gitty = callPackage ../applications/version-management/git-and-tools/gitty { };
-
-  gitui = callPackage ../applications/version-management/git-and-tools/gitui {
-    inherit (darwin.apple_sdk.frameworks) Security AppKit;
-  };
-
-  gitweb = callPackage ../applications/version-management/git-and-tools/gitweb { };
-
-  glab = callPackage ../applications/version-management/git-and-tools/glab { };
-
-  glitter = callPackage ../applications/version-management/git-and-tools/glitter { };
-
-  gst = callPackage ../applications/version-management/git-and-tools/gst { };
-
-  hub = callPackage ../applications/version-management/git-and-tools/hub { };
-
-  hut = callPackage ../applications/version-management/git-and-tools/hut { };
-
-  josh = callPackage ../applications/version-management/git-and-tools/josh { };
-
-  lab = callPackage ../applications/version-management/git-and-tools/lab { };
-
-  lefthook = callPackage ../applications/version-management/git-and-tools/lefthook { };
-
-  legit = callPackage ../applications/version-management/git-and-tools/legit { };
-
-  lucky-commit = callPackage ../applications/version-management/git-and-tools/lucky-commit {
-    inherit (darwin.apple_sdk.frameworks) OpenCL;
-  };
-
-  pass-git-helper = python3Packages.callPackage ../applications/version-management/git-and-tools/pass-git-helper { };
-
-  qgit = qt5.callPackage ../applications/version-management/git-and-tools/qgit { };
-
-  radicle-cli = callPackage ../applications/version-management/git-and-tools/radicle-cli {
-    inherit (darwin) DarwinTools;
-    inherit (darwin.apple_sdk.frameworks) AppKit;
-  };
-
-  radicle-upstream = callPackage ../applications/version-management/git-and-tools/radicle-upstream { };
-
-  rs-git-fsmonitor = callPackage ../applications/version-management/git-and-tools/rs-git-fsmonitor { };
-
-  scmpuff = callPackage ../applications/version-management/git-and-tools/scmpuff { };
-
-  stgit = callPackage ../applications/version-management/git-and-tools/stgit { };
-
-  subgit = callPackage ../applications/version-management/git-and-tools/subgit { };
-
-  svn-all-fast-export = libsForQt5.callPackage ../applications/version-management/git-and-tools/svn-all-fast-export { };
-
-  svn2git = callPackage ../applications/version-management/git-and-tools/svn2git {
-    git = gitSVN;
-  };
-
-  thicket = callPackage ../applications/version-management/git-and-tools/thicket { };
-
-  tig = callPackage ../applications/version-management/git-and-tools/tig {
-    readline = readline81;
-  };
-
-  top-git = callPackage ../applications/version-management/git-and-tools/topgit { };
-
-  transcrypt = callPackage ../applications/version-management/git-and-tools/transcrypt { };
-
-  inherit (haskellPackages) git-annex;
-
-  inherit (haskellPackages) git-brunch;
-
-  git-autofixup = perlPackages.GitAutofixup;
-
-  ghrepo-stats = with python3Packages; toPythonApplication ghrepo-stats;
-
-  git-filter-repo = with python3Packages; toPythonApplication git-filter-repo;
-
-  git-revise = with python3Packages; toPythonApplication git-revise;
+  gitAndTools = recurseIntoAttrs
+    (callPackages ../applications/version-management/git-and-tools { });
+  inherit (gitAndTools)
+    bfg-repo-cleaner
+    bit
+    bitbucket-server-cli
+    bump2version
+    cgit
+    cgit-pink
+    conform
+    darcs-to-git
+    delta
+    diff-so-fancy
+    gex
+    gfold
+    gg-scm
+    ghorg
+    ghq
+    ghr
+    git
+    git-absorb
+    git-aggregator
+    git-annex-metadata-gui
+    git-annex-remote-dbx
+    git-annex-remote-googledrive
+    git-annex-remote-rclone
+    git-annex-utils
+    git-appraise
+    git-backup
+    git-big-picture
+    git-branchless
+    git-bug
+    git-chglog
+    git-cinnabar
+    git-cliff
+    git-codeowners
+    git-codereview
+    git-cola
+    git-crecord
+    git-credential-1password
+    git-credential-keepassxc
+    git-crypt
+    git-delete-merged-branches
+    git-doc
+    git-extras
+    git-fame
+    git-fast-export
+    git-fire
+    git-ftp
+    git-gone
+    git-hound
+    git-hub
+    git-ignore
+    git-imerge
+    git-interactive-rebase-tool
+    git-lfs
+    git-machete
+    git-my
+    git-nomad
+    git-octopus
+    git-open
+    git-privacy
+    git-publish
+    git-quick-stats
+    git-quickfix
+    git-radar
+    git-recent
+    git-remote-codecommit
+    git-remote-gcrypt
+    git-remote-hg
+    git-reparent
+    git-repo gitRepo
+    git-repo-updater
+    git-review
+    git-secret
+    git-secrets
+    git-series
+    git-sizer
+    git-standup
+    git-stree
+    git-subrepo
+    git-subset
+    git-subtrac
+    git-sync
+    git-team
+    git-test
+    git-town
+    git-trim
+    git-up
+    git-vanity-hash
+    git-vendor
+    git-when-merged
+    git-workspace
+    git2cl
+    gitFull
+    gitMinimal
+    gitSVN
+    gita
+    gitbatch
+    gitflow
+    gitfs
+    github-cli gh
+    gitless
+    gitlint
+    gitls
+    gitmux
+    gitnuro
+    gitoxide
+    gitsign
+    gitstats
+    gitstatus
+    gitty
+    gitui
+    gitweb
+    glab
+    glitter
+    gst
+    hub
+    hut
+    josh
+    lab
+    lefthook
+    legit
+    lucky-commit
+    pass-git-helper
+    qgit
+    radicle-cli
+    radicle-upstream
+    rs-git-fsmonitor
+    scmpuff
+    stgit
+    subgit
+    svn-all-fast-export
+    svn2git
+    thicket
+    tig
+    top-git
+    transcrypt
+    # Haskell packages
+    git-annex
+    git-brunch
+    # Perl packages
+    git-autofixup
+    # Python packages
+    ghrepo-stats
+    git-filter-repo
+    git-revise
+  ;
 
   ### APPLICATIONS/EMULATORS
 
