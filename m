From: "Michael Lingelbach" <m.j.lbach@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] toolbox: init at 0.0.99
Date: Fri, 22 Jan 2021 12:24:08 +0000
Message-ID: <110473.patch.abc9d1a554cf@nixpkgs.nixlore.dev>
In-Reply-To: <110473@nixpkgs.nixlore.dev>
References: <110473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110473/commits/abc9d1a554cffa78ba1e01a1d6a23e0bfb7efd15
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/toolbox/default.nix        | 72 +++++++++++++++++++
 .../toolbox/toolbox_glibc.patch               | 21 ++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 95 insertions(+)
 create mode 100644 pkgs/applications/virtualization/toolbox/default.nix
 create mode 100644 pkgs/applications/virtualization/toolbox/toolbox_glibc.patch

diff --git a/pkgs/applications/virtualization/toolbox/default.nix b/pkgs/applications/virtualization/toolbox/default.nix
new file mode 100644
index 000000000000..94239295756e
--- /dev/null
+++ b/pkgs/applications/virtualization/toolbox/default.nix
@@ -0,0 +1,72 @@
+{ lib
+, fetchFromGitHub
+, buildGoModule
+, go-md2man
+, installShellFiles
+, fetchpatch
+, glibc
+}:
+
+buildGoModule rec {
+  pname = "toolbox";
+  version = "0.0.99";
+
+  src = fetchFromGitHub {
+    owner = "containers";
+    repo = "toolbox";
+    rev = version;
+    sha256 = "CKjndWXDLxQ5epco/+TwRFxftbeMhYp/7NOWglF6EL8=";
+  };
+
+  modRoot = "src";
+
+  patches = [
+    ./toolbox_glibc.patch
+    (fetchpatch {
+      url = "https://github.com/containers/toolbox/commit/14cacc4ea6dc8fc51cb1e6bffa221e2dbcb61a0b.patch";
+      sha256 = "DFakCVBj/RgKU5pem3KxKgjorl8FNlHApR56wxWpkpA=";
+    })
+    (fetchpatch {
+      url = "https://github.com/containers/toolbox/commit/a0f34e65c0c6b25b9300ed5f511403a29943a06a.patch";
+      sha256 = "9PZ7pDKlvkpEBQMyfR089nkDvRNRQ4Xzcij3ku1cdqE=";
+    })
+  ];
+
+  postPatch = ''
+    substituteInPlace src/cmd/create.go --subst-var-by glibc ${glibc}
+  '';
+
+  vendorSha256 = "06s97kpbw40571jjp96jpld1qxb2frd4akcrwwxi1minvs24lb5p";
+
+  buildFlagsArray = [
+    "-ldflags=-X github.com/containers/toolbox/pkg/version.currentVersion=${version}"
+  ];
+
+  nativeBuildInputs = [
+    go-md2man
+    installShellFiles
+  ];
+
+  preConfigure = ''
+    substituteInPlace src/cmd/create.go \
+      --replace '"/etc/profile.d/toolbox.sh"}' '"${placeholder "out"}/share/profile.d/toolbox.sh"}'
+  '';
+
+   postInstall = ''
+     cd ..
+     for d in doc/*.md; do
+       go-md2man -in $d -out ''${d%.md}
+     done
+     installManPage doc/*.[1-9]
+     installShellCompletion --bash completion/bash/toolbox
+     install profile.d/toolbox.sh -Dt $out/share/profile.d
+ '';
+
+  meta = with lib; {
+    description = "Unprivileged development environment";
+    homepage = "https://github.com/containers/toolbox";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ mjlbach ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/applications/virtualization/toolbox/toolbox_glibc.patch b/pkgs/applications/virtualization/toolbox/toolbox_glibc.patch
new file mode 100644
index 000000000000..bc582a7cd69c
--- /dev/null
+++ b/pkgs/applications/virtualization/toolbox/toolbox_glibc.patch
@@ -0,0 +1,21 @@
+diff --git a/src/cmd/create.go b/src/cmd/create.go
+index 74e90b1..113ef80 100644
+--- a/src/cmd/create.go
++++ b/src/cmd/create.go
+@@ -207,6 +207,8 @@ func createContainer(container, image, release string, showCommandToEnter bool)
+ 	toolboxPathEnvArg := "TOOLBOX_PATH=" + toolboxPath
+ 	toolboxPathMountArg := toolboxPath + ":/usr/bin/toolbox:ro"
+ 
++	glibcMountArg := "@glibc@:@glibc@:ro"
++
+ 	var runtimeDirectory string
+ 	var xdgRuntimeDirEnv []string
+ 
+@@ -423,6 +425,7 @@ func createContainer(container, image, release string, showCommandToEnter bool)
+ 		"--volume", toolboxPathMountArg,
+ 		"--volume", usrMountArg,
+ 		"--volume", runtimeDirectoryMountArg,
++		"--volume", glibcMountArg,
+ 	}...)
+ 
+ 	createArgs = append(createArgs, avahiSocketMount...)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dd61a9eb7bfa..91b673e03d23 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7056,6 +7056,8 @@ in
 
   podiff = callPackage ../tools/text/podiff { };
 
+  toolbox = callPackage ../applications/virtualization/toolbox { };
+
   podman = if stdenv.isDarwin then
     callPackage ../applications/virtualization/podman { }
   else
