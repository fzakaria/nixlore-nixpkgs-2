From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pipewire: 0.3.18 -> 0.3.21
Date: Sat, 13 Feb 2021 05:40:27 +0000
Message-ID: <112967.patch.641f86661471@nixpkgs.nixlore.dev>
In-Reply-To: <112967@nixpkgs.nixlore.dev>
References: <112967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112967/commits/641f8666147142a0f8b6af120d3456247d122e79
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/pipewire/default.nix      |  4 ++--
 .../libraries/pipewire/installed-tests-path.patch    |  6 +++---
 .../libraries/pipewire/pipewire-pulse-path.patch     | 12 ++++++------
 3 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
index fdd45b4bb0d9..f117c08ed4c3 100644
--- a/pkgs/development/libraries/pipewire/default.nix
+++ b/pkgs/development/libraries/pipewire/default.nix
@@ -39,7 +39,7 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "pipewire";
-  version = "0.3.18";
+  version = "0.3.21";
 
   outputs = [
     "out"
@@ -56,7 +56,7 @@ stdenv.mkDerivation rec {
     owner = "pipewire";
     repo = "pipewire";
     rev = version;
-    sha256 = "1yghhgs18yqrnd0b2r75l5n8yng962r1wszbsi01v6i9zib3jc9g";
+    sha256 = "sha256-2YJzPTMPIoQQeNja3F53SD4gtpdSlbD/i77hBWiQfuQ=";
   };
 
   patches = [
diff --git a/pkgs/development/libraries/pipewire/installed-tests-path.patch b/pkgs/development/libraries/pipewire/installed-tests-path.patch
index 2a92711626bf..d48bd0fed35d 100644
--- a/pkgs/development/libraries/pipewire/installed-tests-path.patch
+++ b/pkgs/development/libraries/pipewire/installed-tests-path.patch
@@ -1,8 +1,8 @@
 diff --git a/meson.build b/meson.build
-index ffee41b4..bab6f019 100644
+index 429ac249..b973b2d3 100644
 --- a/meson.build
 +++ b/meson.build
-@@ -318,8 +318,8 @@ alsa_dep = (get_option('pipewire-alsa')
+@@ -358,8 +358,8 @@ alsa_dep = (get_option('pipewire-alsa')
      ? dependency('alsa', version : '>=1.1.7')
      : dependency('', required: false))
  
@@ -14,7 +14,7 @@ index ffee41b4..bab6f019 100644
  installed_tests_template = files('template.test.in')
  
 diff --git a/meson_options.txt b/meson_options.txt
-index f03033c3..32df6c53 100644
+index 200a8fa2..b205a4f6 100644
 --- a/meson_options.txt
 +++ b/meson_options.txt
 @@ -18,6 +18,9 @@ option('installed_tests',
diff --git a/pkgs/development/libraries/pipewire/pipewire-pulse-path.patch b/pkgs/development/libraries/pipewire/pipewire-pulse-path.patch
index 6ac86b111eef..e0fac00a2f6f 100644
--- a/pkgs/development/libraries/pipewire/pipewire-pulse-path.patch
+++ b/pkgs/development/libraries/pipewire/pipewire-pulse-path.patch
@@ -1,19 +1,19 @@
 diff --git a/meson_options.txt b/meson_options.txt
-index 4b9e46b8..9d73ed06 100644
+index 200a8fa2..45c27ec7 100644
 --- a/meson_options.txt
 +++ b/meson_options.txt
-@@ -147,3 +147,6 @@ option('pw-cat',
- option('udevrulesdir',
+@@ -151,3 +151,6 @@ option('udevrulesdir',
+ option('systemd-user-unit-dir',
         type : 'string',
-        description : 'Directory for udev rules (defaults to /lib/udev/rules.d)')
+        description : 'Directory for user systemd units (defaults to /usr/lib/systemd/user)')
 +option('pipewire_pulse_prefix',
 +       type : 'string',
 +       description : 'Install directory for the pipewire-pulse daemon')
 diff --git a/src/daemon/systemd/user/meson.build b/src/daemon/systemd/user/meson.build
-index 29fc93d4..f78946f2 100644
+index 46dfbbc8..0d975cec 100644
 --- a/src/daemon/systemd/user/meson.build
 +++ b/src/daemon/systemd/user/meson.build
-@@ -6,7 +6,7 @@ install_data(
+@@ -9,7 +9,7 @@ install_data(
  
  systemd_config = configuration_data()
  systemd_config.set('PW_BINARY', join_paths(pipewire_bindir, 'pipewire'))
