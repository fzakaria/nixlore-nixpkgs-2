From: "David Lahm" <david@klinger-lahm.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] ucblogo: init at 6.2.2
Date: Tue, 06 Dec 2022 07:59:54 +0000
Message-ID: <204748.patch.1ca11a949da5@nixpkgs.nixlore.dev>
In-Reply-To: <204748@nixpkgs.nixlore.dev>
References: <204748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204748/commits/1ca11a949da525197dae13810a465a3cdc72fa40
X-GitHub-Login: hllizi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 ++++
 .../interpreters/ucblogo/default.nix          | 34 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/interpreters/ucblogo/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 51fa21323a29..6525c820e4c8 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -16024,4 +16024,10 @@
     github = "ziguana";
     githubId = 45833444;
   };
+  hllizi = {
+    name = "David Lahm";
+    email = "david@klinger-lahm.de";
+    github = "hllizi";
+    githubId = 35627697;
+  };
 }
diff --git a/pkgs/development/interpreters/ucblogo/default.nix b/pkgs/development/interpreters/ucblogo/default.nix
new file mode 100644
index 000000000000..84358bdb12d5
--- /dev/null
+++ b/pkgs/development/interpreters/ucblogo/default.nix
@@ -0,0 +1,34 @@
+{
+        wxGTK32
+,       wrapGAppsHook
+,       autoreconfHook
+,       autoconf-archive
+,       texinfo
+,       tetex
+,       stdenv
+,       fetchFromGitHub
+,       gtk3
+,       lib
+}:
+stdenv.mkDerivation {
+  name = "ucb-logo";
+  version = "6.2.2";
+  src = fetchTarball {
+    url = "https://github.com/jrincayc/ucblogo-code/archive/refs/tags/version_6.2.2.zip";
+    sha256 = "0vzzic9x1kclc2pn57cjwpb2q71h5pvn8cy2ancwww9l8i8qsb0p";
+  };
+  nativeBuildInputs = [
+        autoreconfHook
+        texinfo
+        tetex
+        autoconf-archive
+  ];
+  buildInputs = [
+        gtk3
+        wxGTK32
+        wrapGAppsHook
+      ];
+  meta = with lib; {
+      maintainers = with maintainers; [hllizi];
+    };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5686aeb6db2e..b35b6469ff47 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38152,4 +38152,6 @@ with pkgs;
   aitrack = libsForQt5.callPackage ../applications/misc/aitrack { };
 
   widevine-cdm = callPackage ../applications/networking/browsers/misc/widevine-cdm.nix { };
+
+  ucblogo = callPackage ../development/interpreters/ucblogo { };
 }
