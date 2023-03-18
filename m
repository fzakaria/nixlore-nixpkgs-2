From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] vscode-extensions.ms-vscode-remote.remote-ssh: rename directory
Date: Sat, 18 Mar 2023 17:16:52 +0000
Message-ID: <221878.patch.98e26e47f80b@nixpkgs.nixlore.dev>
In-Reply-To: <221878@nixpkgs.nixlore.dev>
References: <221878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221878/commits/98e26e47f80b92e9a32ba9427faabf0cc06c8261
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix     |  2 +-
 .../ms-vscode-remote.remote-ssh/default.nix   | 95 +++++++++++++++++++
 .../vscode/extensions/remote-ssh/default.nix  | 95 -------------------
 3 files changed, 96 insertions(+), 96 deletions(-)
 create mode 100644 pkgs/applications/editors/vscode/extensions/ms-vscode-remote.remote-ssh/default.nix
 delete mode 100644 pkgs/applications/editors/vscode/extensions/remote-ssh/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 4384d5e0e133..2552bb8f26da 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1996,7 +1996,7 @@ let
         };
       };
 
-      ms-vscode-remote.remote-ssh = callPackage ./remote-ssh { };
+      ms-vscode-remote.remote-ssh = callPackage ./ms-vscode-remote.remote-ssh { };
 
       ms-vscode.theme-tomorrowkit = buildVscodeMarketplaceExtension {
         mktplcRef = {
diff --git a/pkgs/applications/editors/vscode/extensions/ms-vscode-remote.remote-ssh/default.nix b/pkgs/applications/editors/vscode/extensions/ms-vscode-remote.remote-ssh/default.nix
new file mode 100644
index 000000000000..ee2f8dbec9a6
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/ms-vscode-remote.remote-ssh/default.nix
@@ -0,0 +1,95 @@
+{ lib
+, vscode-utils
+, useLocalExtensions ? false
+}:
+# Note that useLocalExtensions requires that vscode-server is not running
+# on host. If it is, you'll need to remove $HOME/.vscode-server,
+# and redo the install by running "Connect to host" on client
+
+let
+  inherit (vscode-utils) buildVscodeMarketplaceExtension;
+
+  nodeVersion = "16";
+
+  # As VS Code executes this code on the remote machine
+  # we test to see if we can build Node from Nixpkgs
+  # otherwise we check if the globally installed Node
+  # is usable.
+  patch = ''
+    # Use Node from nixpkgs for NixOS hosts
+    #
+
+    serverDir="$HOME/.vscode-server/bin/$COMMIT_ID"
+    serverNode="$serverDir/node"
+    echo "VS Code Node: $serverNode"
+
+    # Check if VS Code Server has a non-working Node or the wrong version of Node
+    if ! nodeVersion=$($serverNode -v) || [ "\''${nodeVersion:1:2}" != "${nodeVersion}" ]; then
+      echo "VS Code Node Version: $nodeVersion"
+
+      if nix-build "<nixpkgs>" -A nodejs-${nodeVersion}_x --out-link "$serverDir/nix" && [ -e "$serverDir/nix/bin/node" ]; then
+        nodePath="$serverDir/nix/bin/node"
+      fi
+
+      echo "Node from Nix: $nodePath"
+
+      nodeVersion=$($nodePath -v)
+      echo "Node from Nix Version: $nodeVersion"
+
+      if [ "\''${nodeVersion:1:2}" != "${nodeVersion}" ]; then
+        echo "Getting Node from Nix failed, use Local Node instead"
+        nodePath=$(which node)
+        echo "Local Node: $nodePath"
+        nodeVersion=$($nodePath -v)
+        echo "Local Node Version: $nodeVersion"
+      fi
+
+      if [ "\''${nodeVersion:1:2}" == "${nodeVersion}" ]; then
+        echo PATCH: replacing $serverNode with $nodePath
+        ln -sf $nodePath $serverNode
+      fi
+    fi
+
+    nodeVersion=$($serverNode -v)
+    echo "VS Code Node Version: $nodeVersion"
+
+    if [ "\''${nodeVersion:1:2}" != "${nodeVersion}" ]; then
+      echo "Unsupported VS Code Node version: $nodeVersion", quitting
+      fail_with_exitcode ''${o.InstallExitCode.ServerTransferFailed}
+    fi
+
+    ${lib.optionalString useLocalExtensions ''
+      # Use local extensions
+      if [ -d $HOME/.vscode/extensions ]; then
+        if [ -e $HOME/.vscode-server/extensions ]; then
+          mv $HOME/.vscode-server/extensions $HOME/.vscode-server/extensions.bak
+        fi
+
+        mkdir -p $HOME/.vscode-server
+        ln -s $HOME/.vscode/extensions $HOME/.vscode-server/extensions
+      fi
+    ''}
+
+    #
+    # Start the server
+  '';
+in
+buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "remote-ssh";
+    publisher = "ms-vscode-remote";
+    version = "0.78.0";
+    sha256 = "sha256-vd+9d86Z8429QpQVCZm8gtiJDcMpD++aiFVwvCrPg5w=";
+  };
+
+  postPatch = ''
+    substituteInPlace "out/extension.js" \
+      --replace '# Start the server\n' '${patch}'
+  '';
+
+  meta = with lib; {
+    description = "Use any remote machine with a SSH server as your development environment.";
+    license = licenses.unfree;
+    maintainers = with maintainers; [ SuperSandro2000 tbenst ];
+  };
+}
diff --git a/pkgs/applications/editors/vscode/extensions/remote-ssh/default.nix b/pkgs/applications/editors/vscode/extensions/remote-ssh/default.nix
deleted file mode 100644
index ee2f8dbec9a6..000000000000
--- a/pkgs/applications/editors/vscode/extensions/remote-ssh/default.nix
+++ /dev/null
@@ -1,95 +0,0 @@
-{ lib
-, vscode-utils
-, useLocalExtensions ? false
-}:
-# Note that useLocalExtensions requires that vscode-server is not running
-# on host. If it is, you'll need to remove $HOME/.vscode-server,
-# and redo the install by running "Connect to host" on client
-
-let
-  inherit (vscode-utils) buildVscodeMarketplaceExtension;
-
-  nodeVersion = "16";
-
-  # As VS Code executes this code on the remote machine
-  # we test to see if we can build Node from Nixpkgs
-  # otherwise we check if the globally installed Node
-  # is usable.
-  patch = ''
-    # Use Node from nixpkgs for NixOS hosts
-    #
-
-    serverDir="$HOME/.vscode-server/bin/$COMMIT_ID"
-    serverNode="$serverDir/node"
-    echo "VS Code Node: $serverNode"
-
-    # Check if VS Code Server has a non-working Node or the wrong version of Node
-    if ! nodeVersion=$($serverNode -v) || [ "\''${nodeVersion:1:2}" != "${nodeVersion}" ]; then
-      echo "VS Code Node Version: $nodeVersion"
-
-      if nix-build "<nixpkgs>" -A nodejs-${nodeVersion}_x --out-link "$serverDir/nix" && [ -e "$serverDir/nix/bin/node" ]; then
-        nodePath="$serverDir/nix/bin/node"
-      fi
-
-      echo "Node from Nix: $nodePath"
-
-      nodeVersion=$($nodePath -v)
-      echo "Node from Nix Version: $nodeVersion"
-
-      if [ "\''${nodeVersion:1:2}" != "${nodeVersion}" ]; then
-        echo "Getting Node from Nix failed, use Local Node instead"
-        nodePath=$(which node)
-        echo "Local Node: $nodePath"
-        nodeVersion=$($nodePath -v)
-        echo "Local Node Version: $nodeVersion"
-      fi
-
-      if [ "\''${nodeVersion:1:2}" == "${nodeVersion}" ]; then
-        echo PATCH: replacing $serverNode with $nodePath
-        ln -sf $nodePath $serverNode
-      fi
-    fi
-
-    nodeVersion=$($serverNode -v)
-    echo "VS Code Node Version: $nodeVersion"
-
-    if [ "\''${nodeVersion:1:2}" != "${nodeVersion}" ]; then
-      echo "Unsupported VS Code Node version: $nodeVersion", quitting
-      fail_with_exitcode ''${o.InstallExitCode.ServerTransferFailed}
-    fi
-
-    ${lib.optionalString useLocalExtensions ''
-      # Use local extensions
-      if [ -d $HOME/.vscode/extensions ]; then
-        if [ -e $HOME/.vscode-server/extensions ]; then
-          mv $HOME/.vscode-server/extensions $HOME/.vscode-server/extensions.bak
-        fi
-
-        mkdir -p $HOME/.vscode-server
-        ln -s $HOME/.vscode/extensions $HOME/.vscode-server/extensions
-      fi
-    ''}
-
-    #
-    # Start the server
-  '';
-in
-buildVscodeMarketplaceExtension {
-  mktplcRef = {
-    name = "remote-ssh";
-    publisher = "ms-vscode-remote";
-    version = "0.78.0";
-    sha256 = "sha256-vd+9d86Z8429QpQVCZm8gtiJDcMpD++aiFVwvCrPg5w=";
-  };
-
-  postPatch = ''
-    substituteInPlace "out/extension.js" \
-      --replace '# Start the server\n' '${patch}'
-  '';
-
-  meta = with lib; {
-    description = "Use any remote machine with a SSH server as your development environment.";
-    license = licenses.unfree;
-    maintainers = with maintainers; [ SuperSandro2000 tbenst ];
-  };
-}
