From: "Joseph Heyburn" <jdheyburn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] adguard-exporter: init at rev 23838bf07e3b116f267677e3eb891e5425f99af8
Date: Fri, 11 Mar 2022 15:25:32 +0000
Message-ID: <163676.patch.d59f9399f18d@nixpkgs.nixlore.dev>
In-Reply-To: <163676@nixpkgs.nixlore.dev>
References: <163676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163676/commits/d59f9399f18df5a2ce11dff126961047560429e4
X-GitHub-Login: jdheyburn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 +++++
 .../monitoring/adguard-exporter/default.nix   | 22 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 30 insertions(+)
 create mode 100644 pkgs/servers/monitoring/adguard-exporter/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 077381e8d30b..9f84b8155758 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5613,6 +5613,12 @@
     githubId = 117874;
     name = "Jeroen de Haas";
   };
+  jdheyburn = {
+    email = "jdheyburn@gmail.com";
+    github = "jdheyburn";
+    githubId = 34041368;
+    name = "Joe Heyburn";
+  };
   jdreaver = {
     email = "johndreaver@gmail.com";
     github = "jdreaver";
diff --git a/pkgs/servers/monitoring/adguard-exporter/default.nix b/pkgs/servers/monitoring/adguard-exporter/default.nix
new file mode 100644
index 000000000000..8682744d2fca
--- /dev/null
+++ b/pkgs/servers/monitoring/adguard-exporter/default.nix
@@ -0,0 +1,22 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "adguard-exporter";
+  rev = "23838bf07e3b116f267677e3eb891e5425f99af8";
+
+  src = fetchFromGitHub {
+    inherit rev;
+    owner = "ebrianne";
+    repo = "adguard-exporter";
+    sha256 = "sha256:1ld5kwasa90rmczsmh5zdssar5jryvs9iifhxmbdd67j0qav4bl0";
+  };
+
+  vendorSha256 = "sha256:15bkw31lna648ynq3h0wvd4w60jaci33kr0mp4919rk42ybyb8pw";
+
+  meta = with lib; {
+    description = "Adguard exporter based on eko/pihole-exporter ";
+    homepage = "https://github.com/ebrianne/adguard-exporter";
+    license = licenses.mit;
+    maintainers = with maintainers; [ jdheyburn ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a332494221e8..d4bb6299f28c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34787,4 +34787,6 @@ with pkgs;
   honeytail = callPackage ../servers/tracing/honeycomb/honeytail { };
 
   honeyvent = callPackage ../servers/tracing/honeycomb/honeyvent { };
+
+  adguard-exporter = callPackage ../servers/monitoring/adguard-exporter { };
 }
