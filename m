From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] WIP: virt-v2v: init at 2.3.4
Date: Thu, 01 Jun 2023 18:28:44 +0000
Message-ID: <235432.patch.a213cbf04a49@nixpkgs.nixlore.dev>
In-Reply-To: <235432@nixpkgs.nixlore.dev>
References: <235432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235432/commits/a213cbf04a4908040874163ac78a0bb5c284bd0f
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FIXME: `configure: error: the OCaml module 'nbd' (from libnbd) is required`

https://github.com/libguestfs/virt-v2v

virt-v2v used to be part of libguestfs, but was factored out into its own
repository with the release of libguestfs 1.42.1 (see
https://www.libguestfs.org/guestfs-release-notes-1.42.1.html).
---
 .../virtualization/virt-v2v/default.nix       | 51 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/applications/virtualization/virt-v2v/default.nix

diff --git a/pkgs/applications/virtualization/virt-v2v/default.nix b/pkgs/applications/virtualization/virt-v2v/default.nix
new file mode 100644
index 000000000000..9a38c902c133
--- /dev/null
+++ b/pkgs/applications/virtualization/virt-v2v/default.nix
@@ -0,0 +1,51 @@
+{ lib, stdenv, /*fetchFromGitHub,*/ fetchgit, autoreconfHook, pkg-config
+, cdrkit, xorriso, libguestfs, libnbd, pcre2, libvirt, libxml2, jansson
+, libosinfo, gobject-introspection, ocamlPackages
+}:
+
+stdenv.mkDerivation rec {
+  pname = "virt-v2v";
+  version = "2.3.4";
+
+  #src = fetchFromGitHub {
+  #  owner = "libguestfs";
+  #  repo = pname;
+  #  rev = "refs/tags/v${version}";
+  #  hash = "sha256-PJbeLmc8EX+4d2GNBXX2Rtmrm3g8m459j+J4OC1m/tA=";
+  #};
+
+  # Use fetchgit for submodules (which are missing with fetchFromGitHub).
+  src = fetchgit {
+    url = "https://github.com/libguestfs/virt-v2v";
+    rev = "refs/tags/v${version}";
+    fetchSubmodules = true;
+    hash = "sha256-FtsrbY8ER5KQFUx2x3SqmP9lXyVu5USrjLogagCjJjY=";
+  };
+
+  nativeBuildInputs = [ autoreconfHook pkg-config ];
+
+  # TODO: Consider taking all inputs from libguestfs?
+  buildInputs = [
+    # Needs xorriso, genisoimage or mkisofs -- xorriso chosen for closure size (MOVE THIS COMMENT INTO THE COMMIT MESSAGE)
+    # FIXME: Maybe use cdrkit anyway, because it's an input to libguestfs?
+    xorriso
+
+    libguestfs
+    libnbd
+    pcre2
+    libvirt
+    libxml2
+    jansson
+    libosinfo
+    gobject-introspection
+    ocamlPackages.ocaml
+    ocamlPackages.findlib
+    ocamlPackages.ocaml_libvirt
+    #ocamlPackages.libnbd  # FIXME: missing
+  ];
+
+  meta = {
+    description = "Convert guests from foreign hypervisors to run on KVM";
+    # TODO: more meta attrs.
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bfc06d3f71d5..cfd3f8acd81e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35045,6 +35045,8 @@ with pkgs;
     qtermwidget = lxqt.qtermwidget;
   };
 
+  virt-v2v = callPackage ../applications/virtualization/virt-v2v { };
+
   virtscreen = callPackage ../tools/admin/virtscreen { };
 
   virtual-ans = callPackage ../applications/audio/virtual-ans { };
