From: =?utf-8?q?Samuel_Gr=C3=A4fenstein?= <git@samuelgrf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] chromium: build with PGO
Date: Mon, 26 Oct 2020 19:32:08 +0000
Message-ID: <101786.patch.fa8d01ae46dc@nixpkgs.nixlore.dev>
In-Reply-To: <101786@nixpkgs.nixlore.dev>
References: <101786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101786/commits/fa8d01ae46dc6c7d2d8ac65274beb10988619266
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/chromium/common.nix          |  7 +++++++
 .../networking/browsers/chromium/update.py           |  8 ++++++++
 .../networking/browsers/chromium/upstream-info.json  | 12 ++++++++++++
 3 files changed, 27 insertions(+)

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index 92403598a038..a91b2034ad7f 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -225,6 +225,13 @@ let
       is_official_build = true;
       is_debug = false;
 
+      chrome_pgo_phase = 2; # TODO Remove after updating stable to M87+
+      pgo_data_path =
+        builtins.toString (fetchurl {
+          url = "https://commondatastorage.googleapis.com/chromium-optimization-profiles/pgo_profiles/${upstream-info.pgo-profile.name}";
+          sha256 = upstream-info.pgo-profile.sha256;
+        });
+
       proprietary_codecs = false;
       use_sysroot = false;
       use_gnome_keyring = gnomeKeyringSupport;
diff --git a/pkgs/applications/networking/browsers/chromium/update.py b/pkgs/applications/networking/browsers/chromium/update.py
index b404ca555bff..8363a7641e24 100755
--- a/pkgs/applications/networking/browsers/chromium/update.py
+++ b/pkgs/applications/networking/browsers/chromium/update.py
@@ -16,6 +16,7 @@ from urllib.request import urlopen
 HISTORY_URL = 'https://omahaproxy.appspot.com/history?os=linux'
 DEB_URL = 'https://dl.google.com/linux/chrome/deb/pool/main/g'
 BUCKET_URL = 'https://commondatastorage.googleapis.com/chromium-browser-official'
+PGO_URL = 'https://commondatastorage.googleapis.com/chromium-optimization-profiles/pgo_profiles'
 
 JSON_PATH = dirname(abspath(__file__)) + '/upstream-info.json'
 
@@ -79,6 +80,13 @@ with urlopen(HISTORY_URL) as resp:
         try:
             channel['sha256'] = nix_prefetch_url(f'{BUCKET_URL}/chromium-{build["version"]}.tar.xz')
             channel['sha256bin64'] = nix_prefetch_url(f'{DEB_URL}/google-chrome-{suffix}/google-chrome-{suffix}_{build["version"]}-1_amd64.deb')
+
+            pgo_filename = get_file_revision(build['version'], 'chrome/build/linux.pgo.txt').decode("utf-8").rstrip()
+            channel['pgo-profile'] = {
+                'name': pgo_filename,
+                'sha256': nix_prefetch_url(f'{PGO_URL}/{pgo_filename}')
+            }
+
         except subprocess.CalledProcessError:
             # This build isn't actually available yet.  Continue to
             # the next one.
diff --git a/pkgs/applications/networking/browsers/chromium/upstream-info.json b/pkgs/applications/networking/browsers/chromium/upstream-info.json
index 8a6ed0453a1a..b8c8c6f6ac59 100644
--- a/pkgs/applications/networking/browsers/chromium/upstream-info.json
+++ b/pkgs/applications/networking/browsers/chromium/upstream-info.json
@@ -3,6 +3,10 @@
     "version": "86.0.4240.193",
     "sha256": "0d55xkw3fygqpa3a5bvz7vqmzb0d9w1kis72h54cnwsqgw4xag90",
     "sha256bin64": "1x1f8fv0fi965apk2a5v6jmhz8j5m3rz0k5x5vmkwqprvlblfjpw",
+    "pgo-profile": {
+      "name": "chrome-linux-master-1597082402-c5bd486642405d828e9e780a3fe4cf0c960a0b58.profdata",
+      "sha256": "0ifxvii6fzx5aq1wlksz49qrljvv58779y472mlf5y0vxjk5knkd"
+    },
     "deps": {
       "gn": {
         "version": "2020-08-07",
@@ -16,6 +20,10 @@
     "version": "87.0.4280.47",
     "sha256": "0a3c4kz85857wrbcxqknbqmai250d36nq332l66a83r8sidhbxfq",
     "sha256bin64": "0bjls2airr4p448rx7im1a7gff68yfnfb5vymr4bin4kz0s38mpw",
+    "pgo-profile": {
+      "name": "chrome-linux-4280-1604356843-75758dc7691325d08848840a6660d8bbac79840f.profdata",
+      "sha256": "1lajj3jizfrf8zzq39714g7w6n7b1758542x6927i9s0d4y1qirx"
+    },
     "deps": {
       "gn": {
         "version": "2020-09-09",
@@ -29,6 +37,10 @@
     "version": "88.0.4315.5",
     "sha256": "0k6man2xq8vmnk73dqv3fcc9929agqq8j6s6nvc9z653q4jdphkw",
     "sha256bin64": "0m139w8lwaawridk8in24ss1g1i6ah5298xky226k3vhk5i4mn3j",
+    "pgo-profile": {
+      "name": "chrome-linux-master-1604426269-c37b60c52a129039000efce9374c5d976d3c4e8a.profdata",
+      "sha256": "10mzlb5qqm2qz8s7f15hyjnpl7sbx0j1d6sr3gpm60icymdhqps3"
+    },
     "deps": {
       "gn": {
         "version": "2020-10-21",
