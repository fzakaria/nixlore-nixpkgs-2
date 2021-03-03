From: "Sebastian Zivota" <sebastian.zivota@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kakoune.cr: Init at 0.1.0
Date: Wed, 03 Mar 2021 18:44:57 +0000
Message-ID: <115011.patch.72845576fa87@nixpkgs.nixlore.dev>
In-Reply-To: <115011@nixpkgs.nixlore.dev>
References: <115011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115011/commits/72845576fa8710867c1907b7fbe59a311aef667e
X-GitHub-Login: loewenheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/kakoune.cr/default.nix            | 49 +++++++++++++++++++
 .../editors/kakoune.cr/shard.lock             | 10 ++++
 .../editors/kakoune.cr/shards.nix             | 14 ++++++
 pkgs/top-level/all-packages.nix               |  2 +
 4 files changed, 75 insertions(+)
 create mode 100644 pkgs/applications/editors/kakoune.cr/default.nix
 create mode 100644 pkgs/applications/editors/kakoune.cr/shard.lock
 create mode 100644 pkgs/applications/editors/kakoune.cr/shards.nix

diff --git a/pkgs/applications/editors/kakoune.cr/default.nix b/pkgs/applications/editors/kakoune.cr/default.nix
new file mode 100644
index 000000000000..f12d5a5e368e
--- /dev/null
+++ b/pkgs/applications/editors/kakoune.cr/default.nix
@@ -0,0 +1,49 @@
+{ bat, crystal, fd, fzf, fetchFromGitHub, fetchurl, jq, kakoune, lib, stdenv }:
+let
+  icon = fetchurl {
+    url = "https://github.com/mawww/kakoune/raw/master/doc/kakoune_logo.svg";
+    sha256 = "1x9gdrnrqgzvr1ixr6s8ff6cvz01yp2xdh5ad6nbh6p2d094h617";
+    name = "kakoune.svg";
+  };
+
+in crystal.buildCrystalPackage rec {
+  pname = "kakoune-cr";
+  version = "unstable-2021-04-30";
+
+  propagatedUserEnvPkgs = [ bat fd fzf jq ];
+  doInstallCheck = false;
+
+  src = fetchFromGitHub {
+    repo = "kakoune.cr";
+    owner = "alexherbo2";
+    rev = "c0bfd9e76a972359098af9f1957ab681e3a54318";
+    sha256 = "sha256-acqC5RT9duI/zmE5Nk7COI2sQzvi0lkmLJ8orvBOL7c=";
+  };
+
+  crystalBinaries.kcr.src = "src/cli.cr";
+
+  format = "shards";
+  shardsFile = ./shards.nix;
+  lockFile = ./shard.lock;
+
+  preConfigure = ''
+    substituteInPlace src/version.cr --replace \
+    '`git describe --tags --always`' \
+    '"${version}"'
+  '';
+
+  postInstall = ''
+    install -Dm555 share/kcr/commands/*/kcr-* -t $out/bin
+    install -Dm444 ${icon} -t $out/share/icons/hicolor/scalable/apps/${icon.name}
+    install -Dm444 share/kcr/applications/kakoune.desktop -t $out/share/applications
+    cp -r share/kcr $out/share/
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/alexherbo2/kakoune.cr";
+    description = "A command-line tool for Kakoune";
+    license = licenses.unlicense;
+    maintainers = with maintainers; [ loewenheim ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/applications/editors/kakoune.cr/shard.lock b/pkgs/applications/editors/kakoune.cr/shard.lock
new file mode 100644
index 000000000000..98a75ee2e5a7
--- /dev/null
+++ b/pkgs/applications/editors/kakoune.cr/shard.lock
@@ -0,0 +1,10 @@
+version: 2.0
+shards:
+  fifo:
+    git: https://github.com/alexherbo2/fifo.cr.git
+    version: 0.1.0+git.commit.a5df8025fd3ab182ae2511d525f708cbbe0ed43a
+
+  rsub:
+    git: https://github.com/alexherbo2/rsub.cr.git
+    version: 0.1.0+git.commit.fb52b9e80fafef84afd79aee37240068913861fa
+
diff --git a/pkgs/applications/editors/kakoune.cr/shards.nix b/pkgs/applications/editors/kakoune.cr/shards.nix
new file mode 100644
index 000000000000..ec275e14f6aa
--- /dev/null
+++ b/pkgs/applications/editors/kakoune.cr/shards.nix
@@ -0,0 +1,14 @@
+{
+  fifo = {
+    owner = "alexherbo2";
+    repo = "fifo.cr";
+    rev = "a5df8025fd3ab182ae2511d525f708cbbe0ed43a";
+    sha256 = "14n80wm3n36fpp7apih3bymsvrj0w5x7wg8a8j0b4rzydap8mljg";
+  };
+  rsub = {
+    owner = "alexherbo2";
+    repo = "rsub.cr";
+    rev = "fb52b9e80fafef84afd79aee37240068913861fa";
+    sha256 = "13l8jiskmm0w9yw4rj41jwv3iix04m5zbny727wxyghxfwk6wxfx";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8294ff9ad8a8..11b4725513bb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6043,6 +6043,8 @@ in
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
+  kakoune-cr = callPackage ../applications/editors/kakoune.cr { };
+
   kbdd = callPackage ../applications/window-managers/kbdd { };
 
   kbs2 = callPackage ../tools/security/kbs2 {
