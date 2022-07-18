From: "aiotter" <git@aiotter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] ble.sh: move package from pkgs.ble-sh to pkgs.blesh
Date: Mon, 18 Jul 2022 15:17:37 +0000
Message-ID: <181963.patch.f117985a0fa9@nixpkgs.nixlore.dev>
In-Reply-To: <181963@nixpkgs.nixlore.dev>
References: <181963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181963/commits/f117985a0fa96a770cc0da57064676d716354bf4
X-GitHub-Login: aiotter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/bash/ble.sh/default.nix | 71 -----------------------------
 pkgs/shells/bash/blesh/default.nix  | 71 +++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  2 +-
 3 files changed, 72 insertions(+), 72 deletions(-)
 delete mode 100644 pkgs/shells/bash/ble.sh/default.nix
 create mode 100644 pkgs/shells/bash/blesh/default.nix

diff --git a/pkgs/shells/bash/ble.sh/default.nix b/pkgs/shells/bash/ble.sh/default.nix
deleted file mode 100644
index 1615bff28437..000000000000
--- a/pkgs/shells/bash/ble.sh/default.nix
+++ /dev/null
@@ -1,71 +0,0 @@
-{ lib, stdenvNoCC, fetchFromGitHub, git, curl, jq, nix-prefetch, bashInteractive, runtimeShell }:
-
-stdenvNoCC.mkDerivation rec {
-  name = "ble.sh";
-  version = "2022-07-21";
-
-  src = fetchFromGitHub {
-    owner = "akinomyoga";
-    repo = "ble.sh";
-    rev = "a45077599d5c48d946de6e9b3c4baaaae9fc2633";
-    hash = "sha256-YUfDr3wmv7UGAoDQJBuXve0R34cQua4OyooppYXJIlU=";
-    fetchSubmodules = true;
-    leaveDotGit = true;
-  };
-
-  nativeBuildInputs = [ git ];
-  buildInputs = [ curl jq nix-prefetch ];
-
-  doCheck = true;
-  checkInputs = [ bashInteractive ];
-
-  installFlags = [ "INSDIR=$(out)/share" ];
-  postInstall = ''
-    mkdir -p "$out/bin"
-    cat <<SCRIPT >"$out/bin/ble.sh-share"
-    #!${runtimeShell}
-    # Run this script to find the ble.sh shared folder
-    # where all the shell scripts are living.
-    echo "$out/share/ble.sh"
-    SCRIPT
-    chmod +x "$out/bin/ble.sh-share"
-
-    mkdir -p "$out/share/lib"
-    cat <<SCRIPT >"$out/share/lib/_package.sh"
-    _ble_base_package_type=nix
-
-    function ble/base/package:nix/update {
-      local rev=\$(${curl}/bin/curl -sL 'https://api.github.com/repos/akinomyoga/ble.sh/branches/master' | ${jq}/bin/jq -r '.commit.sha')
-      [[ "\$rev" == "${src.rev}" ]] && return 6
-
-      # We use fetchgit here, because nix-prefetch's fetchFromGitHub is broken
-      local hash="\$(${nix-prefetch}/bin/nix-prefetch fetchgit --url 'https://github.com/akinomyoga/ble.sh.git' --branchName master --rev \$rev --leaveDotGit --fetchSubmodules 2>/dev/null)"
-
-      cat <<STDERR >/dev/stderr
-    You cannot update ble.sh to the latest version with Nix.
-    The latest ble.sh from master branch can be installed by overriding nixpkgs like following.
-
-      pkgs.ble-sh.overrideAttrs (_: {
-        src = pkgs.fetchFromGitHub {
-          owner = "akinomyoga";
-          repo = "ble.sh";
-          rev = "\$rev";
-          hash = "\$hash";
-          fetchSubmodules = true;
-          leaveDotGit = true;
-        };
-      });
-    STDERR
-      return 1
-    }
-    SCRIPT
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/akinomyoga/ble.sh";
-    description = "Bash Line Editor -- a full-featured line editor written in pure Bash";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ aiotter ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/shells/bash/blesh/default.nix b/pkgs/shells/bash/blesh/default.nix
new file mode 100644
index 000000000000..b4e3f571b781
--- /dev/null
+++ b/pkgs/shells/bash/blesh/default.nix
@@ -0,0 +1,71 @@
+{ lib, stdenvNoCC, fetchFromGitHub, git, curl, jq, nix-prefetch, bashInteractive, runtimeShell }:
+
+stdenvNoCC.mkDerivation rec {
+  name = "ble.sh";
+  version = "2022-07-21";
+
+  src = fetchFromGitHub {
+    owner = "akinomyoga";
+    repo = "ble.sh";
+    rev = "a45077599d5c48d946de6e9b3c4baaaae9fc2633";
+    hash = "sha256-YUfDr3wmv7UGAoDQJBuXve0R34cQua4OyooppYXJIlU=";
+    fetchSubmodules = true;
+    leaveDotGit = true;
+  };
+
+  nativeBuildInputs = [ git ];
+  buildInputs = [ curl jq nix-prefetch ];
+
+  doCheck = true;
+  checkInputs = [ bashInteractive ];
+
+  installFlags = [ "INSDIR=$(out)/share" ];
+  postInstall = ''
+    mkdir -p "$out/bin"
+    cat <<SCRIPT >"$out/bin/blesh-share"
+    #!${runtimeShell}
+    # Run this script to find the ble.sh shared folder
+    # where all the shell scripts are living.
+    echo "$out/share/ble.sh"
+    SCRIPT
+    chmod +x "$out/bin/blesh-share"
+
+    mkdir -p "$out/share/lib"
+    cat <<SCRIPT >"$out/share/lib/_package.sh"
+    _ble_base_package_type=nix
+
+    function ble/base/package:nix/update {
+      local rev=\$(${curl}/bin/curl -sL 'https://api.github.com/repos/akinomyoga/ble.sh/branches/master' | ${jq}/bin/jq -r '.commit.sha')
+      [[ "\$rev" == "${src.rev}" ]] && return 6
+
+      # We use fetchgit here, because nix-prefetch's fetchFromGitHub is broken
+      local hash="\$(${nix-prefetch}/bin/nix-prefetch fetchgit --url 'https://github.com/akinomyoga/ble.sh.git' --branchName master --rev \$rev --leaveDotGit --fetchSubmodules 2>/dev/null)"
+
+      cat <<STDERR >/dev/stderr
+    You cannot update ble.sh to the latest version with Nix.
+    The latest ble.sh from master branch can be installed by overriding nixpkgs like following.
+
+      pkgs.ble-sh.overrideAttrs (_: {
+        src = pkgs.fetchFromGitHub {
+          owner = "akinomyoga";
+          repo = "ble.sh";
+          rev = "\$rev";
+          hash = "\$hash";
+          fetchSubmodules = true;
+          leaveDotGit = true;
+        };
+      });
+    STDERR
+      return 1
+    }
+    SCRIPT
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/akinomyoga/ble.sh";
+    description = "Bash Line Editor -- a full-featured line editor written in pure Bash";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ aiotter ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 42898c1a24c7..5e8ce042a260 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12378,7 +12378,7 @@ with pkgs;
 
   yarn-bash-completion = callPackage ../shells/bash/yarn-completion { };
 
-  ble-sh = callPackage ../shells/bash/ble.sh { };
+  blesh = callPackage ../shells/bash/blesh { };
 
   undistract-me = callPackage ../shells/bash/undistract-me { };
 
