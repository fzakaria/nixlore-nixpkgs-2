From: "Mark" <mrkswrn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ramfetch: init at v1.1.0
Date: Tue, 14 Mar 2023 22:53:03 +0000
Message-ID: <221231.patch.20ae12dbcd55@nixpkgs.nixlore.dev>
In-Reply-To: <221231@nixpkgs.nixlore.dev>
References: <221231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221231/commits/20ae12dbcd55c010e2095bb35b9be5f63ee63421
X-GitHub-Login: markbeep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2305.section.md   |  2 ++
 pkgs/tools/misc/ramfetch/default.nix          | 36 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 40 insertions(+)
 create mode 100644 pkgs/tools/misc/ramfetch/default.nix

diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
index b5e157cdb76e..2e59417dbb0d 100644
--- a/nixos/doc/manual/release-notes/rl-2305.section.md
+++ b/nixos/doc/manual/release-notes/rl-2305.section.md
@@ -59,6 +59,8 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - [v2rayA](https://v2raya.org), a Linux web GUI client of Project V which supports V2Ray, Xray, SS, SSR, Trojan and Pingtunnel. Available as [services.v2raya](options.html#opt-services.v2raya.enable).
 
+- [ramfetch](https://codeberg.org/o69mar/ramfetch), a "fetch" tool which displays memory info using /proc/meminfo.
+
 - [ulogd](https://www.netfilter.org/projects/ulogd/index.html), a userspace logging daemon for netfilter/iptables related logging. Available as [services.ulogd](options.html#opt-services.ulogd.enable).
 
 - [jellyseerr](https://github.com/Fallenbagel/jellyseerr), a web-based requests manager for Jellyfin, forked from Overseerr. Available as [services.jellyseerr](#opt-services.jellyseerr.enable).
diff --git a/pkgs/tools/misc/ramfetch/default.nix b/pkgs/tools/misc/ramfetch/default.nix
new file mode 100644
index 000000000000..8c0fd7a1c7a3
--- /dev/null
+++ b/pkgs/tools/misc/ramfetch/default.nix
@@ -0,0 +1,36 @@
+{ lib
+, stdenv
+, fetchgit
+}:
+
+stdenv.mkDerivation {
+  name = "ramfetch";
+  version = "v1.1.0";
+
+  src = fetchgit {
+    url = "https://codeberg.org/o69mar/ramfetch.git";
+    rev = "v1.1.0";
+    sha256 = "sha256-XUph+rTbw5LXWRq+OSKl0EjFac+MQAx3NBu4rWdWR3w=";
+  };
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/bin"
+    chmod 755 ramfetch
+    mv ramfetch $out/bin/ramfetch
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "ramfetch is a \"fetch\" tool which displays memory info using /proc/meminfo";
+    homepage = "https://codeberg.org/o69mar/ramfetch";
+    platforms = platforms.linux;
+    license = licenses.mit;
+    maintainers = [ maintainers.markbeep ];
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2567a534bfaa..ab110a172c86 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11532,6 +11532,8 @@ with pkgs;
 
   rambox = callPackage ../applications/networking/instant-messengers/rambox { };
 
+  ramfetch = callPackage ../tools/misc/ramfetch { };
+
   rar = callPackage ../tools/archivers/rar { };
 
   rarcrack = callPackage ../tools/security/rarcrack { };
