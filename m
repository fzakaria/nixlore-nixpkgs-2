From: "Patrick Winter" <patrickwinter@posteo.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waypoint: init at 0.1.2
Date: Sun, 18 Oct 2020 15:53:25 +0000
Message-ID: <100994.patch.349700a2e943@nixpkgs.nixlore.dev>
In-Reply-To: <100994@nixpkgs.nixlore.dev>
References: <100994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100994/commits/349700a2e943001164f31543a7d07e185c71b6b5
X-GitHub-Login: winpat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/waypoint/default.nix   | 54 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/applications/networking/cluster/waypoint/default.nix

diff --git a/pkgs/applications/networking/cluster/waypoint/default.nix b/pkgs/applications/networking/cluster/waypoint/default.nix
new file mode 100644
index 000000000000..8c4e1bab5142
--- /dev/null
+++ b/pkgs/applications/networking/cluster/waypoint/default.nix
@@ -0,0 +1,54 @@
+{ stdenv
+, buildGoModule
+, fetchgit
+, go-bindata
+, git
+}:
+
+buildGoModule rec {
+  pname = "waypoint";
+  version = "0.1.2";
+  rev = "v${version}";
+
+  # Waypoint is built through a Makefile, which reads information from the Git
+  # repository. We use fetchgit instead of fetchFromGitHub, to preserve the .git
+  # directory and keep the upstream Makefile intact.
+  src = fetchgit {
+    url = "https://github.com/hashicorp/waypoint.git";
+    sha256 = "19ycqmqppqxbg2j5y2p8kq0f1pwihxjqbhibpf8r9dpwx36i5jbf";
+    leaveDotGit = true;
+    inherit rev;
+  };
+
+  subPackages = ["."];
+
+  vendorSha256 = "0cfr5dvhw9d8yvamc7fi58j11nky0yifrfhzyvaj9p64jll8pv72";
+  deleteVendor = true;
+
+  nativeBuildInputs = [ go-bindata git ];
+  buildFlagsArray = [
+    "-ldflags"
+    "-X github.com/hashicorp/waypoint/version.GitDescribe=v${version}"
+  ];
+
+  CGO_ENABLED = 0;
+  dontPatchELF = true;
+
+  buildPhase = ''
+    make bin
+    mkdir -p $out/bin
+    cp waypoint{,-entrypoint} $out/bin/
+  '';
+
+  testPhase = ''
+    make test
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A tool to build, deploy, and release any application on any platform.";
+    homepage = "https://www.waypointproject.io/";
+    platforms = platforms.linux;
+    license = licenses.mpl20;
+    maintainers = with maintainers; [ winpat ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 850c4243b0d4..e099b55f0f2d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24090,6 +24090,8 @@ in
 
   waypipe = callPackage ../applications/networking/remote/waypipe { };
 
+  waypoint = callPackage ../applications/networking/cluster/waypoint {};
+
   wayv = callPackage ../tools/X11/wayv {};
 
   wayvnc = callPackage ../applications/networking/remote/wayvnc { };
