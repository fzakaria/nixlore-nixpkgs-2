From: "Mathieu Fenniak" <mathieu@fenniak.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] prometheus-podman-exporter: init at version 1.1.0
Date: Mon, 07 Nov 2022 21:23:42 +0000
Message-ID: <200087.patch.afb2050f2236@nixpkgs.nixlore.dev>
In-Reply-To: <200087@nixpkgs.nixlore.dev>
References: <200087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200087/commits/afb2050f223610dd0cf7b0af0926ec820b3317a5
X-GitHub-Login: mfenniak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 +++
 .../monitoring/prometheus/podman-exporter.nix | 46 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 3 files changed, 53 insertions(+)
 create mode 100644 pkgs/servers/monitoring/prometheus/podman-exporter.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 99907a6877f8..4c9d7b82ebbe 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8858,6 +8858,12 @@
     github = "Mephistophiles";
     githubId = 4850908;
   };
+  mfenniak = {
+    email = "mathieu@fenniak.net";
+    name = "Mathieu Fenniak";
+    github = "mfenniak";
+    githubId = 91093;
+  };
   mfossen = {
     email = "msfossen@gmail.com";
     github = "mfossen";
diff --git a/pkgs/servers/monitoring/prometheus/podman-exporter.nix b/pkgs/servers/monitoring/prometheus/podman-exporter.nix
new file mode 100644
index 000000000000..d357fc22d9a5
--- /dev/null
+++ b/pkgs/servers/monitoring/prometheus/podman-exporter.nix
@@ -0,0 +1,46 @@
+{ lib
+, stdenv
+, buildGoModule
+, fetchFromGitHub
+, nixosTests
+, btrfs-progs
+, pkg-config
+, gpgme
+, lvm2
+, runc # Default container runtime
+, crun # Container runtime (default with cgroups v2 for podman/buildah)
+, conmon # Container runtime monitor
+, makeWrapper
+}:
+
+buildGoModule rec {
+  pname = "prometheus-podman-exporter";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "containers";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-3Itk7c6NbSPfbu9PV/2SwDmogTJEM01AqRuV44JsMjU=";
+  };
+
+  vendorSha256 = null;
+
+  nativeBuildInputs = [ makeWrapper pkg-config ];
+  buildInputs = [ btrfs-progs gpgme lvm2.dev ];
+
+  doCheck = true;
+
+  postInstall = ''
+    wrapProgram $out/bin/${pname} \
+      --prefix PATH : ${lib.makeBinPath [ runc crun conmon ]}
+  '';
+
+  meta = with lib; {
+    inherit (src.meta) homepage;
+    description = "A Prometheus exporter for podman environments";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ mfenniak ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 51a52a449159..43fe8a416e8a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24296,6 +24296,7 @@ with pkgs;
   };
   prometheus-openvpn-exporter = callPackage ../servers/monitoring/prometheus/openvpn-exporter.nix { };
   prometheus-pihole-exporter = callPackage ../servers/monitoring/prometheus/pihole-exporter.nix {  };
+  prometheus-podman-exporter = callPackage ../servers/monitoring/prometheus/podman-exporter.nix { };
   prometheus-postfix-exporter = callPackage ../servers/monitoring/prometheus/postfix-exporter.nix { };
   prometheus-postgres-exporter = callPackage ../servers/monitoring/prometheus/postgres-exporter.nix { };
   prometheus-process-exporter = callPackage ../servers/monitoring/prometheus/process-exporter.nix { };
