From: "Ricky Grassmuck" <rigrassm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nomad_1_2: init at 1.2.2
Date: Fri, 19 Nov 2021 00:35:12 +0000
Message-ID: <146565.patch.b4ce992d9d33@nixpkgs.nixlore.dev>
In-Reply-To: <146565@nixpkgs.nixlore.dev>
References: <146565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146565/commits/b4ce992d9d333bfa95bdaef5bc7ccef2aa363b19
X-GitHub-Login: RickyGrassmuck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/from_md/release-notes/rl-2205.section.xml | 10 ++++++++--
 nixos/doc/manual/release-notes/rl-2205.section.md    |  2 ++
 pkgs/applications/networking/cluster/nomad/1.2.nix   | 12 ++++++++++++
 pkgs/top-level/all-packages.nix                      |  7 ++++++-
 4 files changed, 28 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/applications/networking/cluster/nomad/1.2.nix

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
index 4752cad6c7b0..a8979fe64011 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
@@ -61,7 +61,13 @@
   </section>
   <section xml:id="sec-release-22.05-notable-changes">
     <title>Other Notable Changes</title>
-    <para>
-    </para>
+    <itemizedlist spacing="compact">
+      <listitem>
+        <para>
+          The <literal>nomad</literal> package now defaults to a 1.2.x
+          release instead of 1.1.x
+        </para>
+      </listitem>
+    </itemizedlist>
   </section>
 </section>
diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
index b0526a1fb3b4..849f1c60b77e 100644
--- a/nixos/doc/manual/release-notes/rl-2205.section.md
+++ b/nixos/doc/manual/release-notes/rl-2205.section.md
@@ -28,3 +28,5 @@ In addition to numerous new and upgraded packages, this release has the followin
   `pkgs.emacsPackages.nongnuPackages` where the new versions will release.
 
 ## Other Notable Changes {#sec-release-22.05-notable-changes}
+
+- The `nomad` package now defaults to a 1.2.x release instead of 1.1.x
diff --git a/pkgs/applications/networking/cluster/nomad/1.2.nix b/pkgs/applications/networking/cluster/nomad/1.2.nix
new file mode 100644
index 000000000000..56a8ff269210
--- /dev/null
+++ b/pkgs/applications/networking/cluster/nomad/1.2.nix
@@ -0,0 +1,12 @@
+{ callPackage
+, buildGoModule
+, nvidia_x11
+, nvidiaGpuSupport
+}:
+
+callPackage ./genericModule.nix {
+  inherit buildGoModule nvidia_x11 nvidiaGpuSupport;
+  version = "1.2.2";
+  sha256 = "sha256-hFoyI1Py85XYcqyDAY+txQlQf2MXTSnHRWazqg9V3eE";
+  vendorSha256 = "sha256-vR3v/8IVNCMIYDudqXletmkYcHj9w8VNMYs8T1AQUDY";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d59ddeebba35..80ede77dbdd7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7935,7 +7935,7 @@ with pkgs;
 
   noip = callPackage ../tools/networking/noip { };
 
-  nomad = nomad_1_1;
+  nomad = nomad_1_2;
 
   # Nomad never updates major go versions within a release series and is unsupported
   # on Go versions that it did not ship with. Due to historic bugs when compiled
@@ -7952,6 +7952,11 @@ with pkgs;
     inherit (linuxPackages) nvidia_x11;
     nvidiaGpuSupport = config.cudaSupport or false;
   };
+  nomad_1_2 = callPackage ../applications/networking/cluster/nomad/1.2.nix {
+    buildGoModule = buildGo117Module;
+    inherit (linuxPackages) nvidia_x11;
+    nvidiaGpuSupport = config.cudaSupport or false;
+  };
 
   nomad-autoscaler = callPackage ../applications/networking/cluster/nomad-autoscaler { };
 
