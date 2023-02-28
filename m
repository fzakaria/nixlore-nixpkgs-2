From: =?utf-8?q?Jos=C3=A9_Luis_Lafuente?= <jose.lafuente@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add example
Date: Tue, 28 Feb 2023 16:31:10 +0000
Message-ID: <218834.patch.36a115aed80a@nixpkgs.nixlore.dev>
In-Reply-To: <218834@nixpkgs.nixlore.dev>
References: <218834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218834/commits/36a115aed80a2d6b795168bf57ed92c7f68219b4
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/simple-pkg/default.nix | 68 +++++++++++++++++++
 pkgs/applications/misc/simple-pkg/info.json   | 13 ++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 83 insertions(+)
 create mode 100644 pkgs/applications/misc/simple-pkg/default.nix
 create mode 100644 pkgs/applications/misc/simple-pkg/info.json

diff --git a/pkgs/applications/misc/simple-pkg/default.nix b/pkgs/applications/misc/simple-pkg/default.nix
new file mode 100644
index 000000000000..c15c2f7cd6da
--- /dev/null
+++ b/pkgs/applications/misc/simple-pkg/default.nix
@@ -0,0 +1,68 @@
+# Original in external repo, but copied to nixpkgs by nixpkgsUpdater
+{ lib
+, stdenv
+, autoreconfHook
+
+  # New helper functions
+, nixpkgsUpdater
+, srcFromJSON
+
+  # projectSrc is overloaded, it can be:
+  # - Path to an "info.json" file (That's the case in nixpkgs)
+  # - The src attribute passed to mkDerivation (That's the case in upstream)
+, projectSrc ? ./info.json
+}:
+
+let
+  srcData = srcFromJSON projectSrc;
+in
+
+stdenv.mkDerivation {
+  pname = "simple";
+
+  inherit (srcData) src version;
+
+  nativeBuildInputs = [ autoreconfHook ];
+  preAutoreconf = "cd src";
+
+  passthru.updateScript = nixpkgsUpdater {
+    # See
+    # https://nixos.org/manual/nixpkgs/stable/#chap-pkgs-fetchers
+    # Supported fetchers: fetchFromGitHub
+    fetcher = "fetchFromGitHub";
+
+    # Extra args for the fetcher function
+    # All the arguments we want to pass to the underlaying fetch function (fetchgit, fetchFromGitHub, ...),
+    # except hash and rev
+    fetcherArgs = {
+      owner = "jlesquembre";
+      repo = "simple-flake";
+    };
+
+    # List of files to sync with nixpkgs, relative to the Git repository root.
+    # The most common case is to sync itself
+    syncFiles = [ "pkgs/default.nix" ];
+
+    # Optionally, we can provide a script to find the latest version. If not provided, the default one is used
+    # getLastVersion =
+    #   writeShellApplication {
+    #     name = "get-last-version";
+    #     runtimeInputs = [ curl jq ];
+    #     text =
+    #       ''
+    #         curl -s "https://api.github.com/repos/jlesquembre/simple-flake/tags" | jq -r '.[0].name'
+    #       '';
+    #   };
+
+
+  };
+  meta = with lib; {
+    description = "A simple package";
+    homepage = "https://test.com/";
+    license = licenses.epl10;
+    longDescription = ''
+    '';
+    maintainers = with maintainers; [ jlesquembre ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/applications/misc/simple-pkg/info.json b/pkgs/applications/misc/simple-pkg/info.json
new file mode 100644
index 000000000000..841d038901e4
--- /dev/null
+++ b/pkgs/applications/misc/simple-pkg/info.json
@@ -0,0 +1,13 @@
+{
+  "fetcher": "fetchFromGitHub",
+  "fetcherArgs": {
+    "owner": "jlesquembre",
+    "repo": "simple-flake",
+    "hash": "sha256-x9BrU5hj6HsnRudt7a7qEJOTX2WU1UdAxiPK40NLvew=",
+    "rev": "v1.0"
+  },
+  "syncFiles": [
+    "pkgs/default.nix"
+  ],
+  "version": "1.0"
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 816a7bb0333a..e0eb10f8afb6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -120,6 +120,8 @@ with pkgs;
 
   ### Nixpkgs maintainer tools
 
+  simple-pkg = callPackage ../applications/misc/simple-pkg { };
+
   nixpkgsUpdater = callPackage ../nixpkgs-updater/default.nix { };
 
   srcFromJSON = callPackage ../nixpkgs-updater/src-from-json.nix { };
