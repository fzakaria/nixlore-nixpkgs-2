From: "Nicholas Sielicki" <git@opensource.nslick.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] shells/zsh: add zsh-histdb
Date: Sat, 26 Nov 2022 18:44:54 +0000
Message-ID: <203103.patch.cc26422aa62f@nixpkgs.nixlore.dev>
In-Reply-To: <203103@nixpkgs.nixlore.dev>
References: <203103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203103/commits/cc26422aa62fe97c5e2a13d28c49402533eb9938
X-GitHub-Login: sielicki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

closes #145169
---
 pkgs/shells/zsh/zsh-histdb-fzf/default.nix  | 29 ++++++++++++
 pkgs/shells/zsh/zsh-histdb-skim/default.nix | 31 +++++++++++++
 pkgs/shells/zsh/zsh-histdb/default.nix      | 51 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  4 ++
 4 files changed, 115 insertions(+)
 create mode 100644 pkgs/shells/zsh/zsh-histdb-fzf/default.nix
 create mode 100644 pkgs/shells/zsh/zsh-histdb-skim/default.nix
 create mode 100644 pkgs/shells/zsh/zsh-histdb/default.nix

diff --git a/pkgs/shells/zsh/zsh-histdb-fzf/default.nix b/pkgs/shells/zsh/zsh-histdb-fzf/default.nix
new file mode 100644
index 000000000000..c178f1b33955
--- /dev/null
+++ b/pkgs/shells/zsh/zsh-histdb-fzf/default.nix
@@ -0,0 +1,29 @@
+{ lib, stdenv, fetchFromGitHub, fzf, zsh-histdb }:
+
+stdenv.mkDerivation rec {
+  pname = "zsh-histdb-fzf";
+  version = src.rev;
+
+  src = fetchFromGitHub {
+    owner = "m42e";
+    repo = pname;
+    rev = "055523a798acf02a67e242b3281d917f5ee4309a";
+    sha256 = "sha256-5R6XImDVswD/vTWQRtL28XHNzqurUeukfLevQeMDpuY=";
+  };
+
+  strictDeps = true;
+  dontBuild = true;
+
+  buildInputs = [ fzf zsh-histdb ];
+
+  installPhase = ''
+    install -D -t $out/share/zsh/plugins/fzf-histdb/ fzf-histdb.zsh
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/m42e/zsh-histdb-fzf";
+    license = licenses.mit;
+    description = "uses fzf for searching the history kept with zsh-histdb.";
+    maintainers = with maintainers; [ sielicki ];
+  };
+}
diff --git a/pkgs/shells/zsh/zsh-histdb-skim/default.nix b/pkgs/shells/zsh/zsh-histdb-skim/default.nix
new file mode 100644
index 000000000000..e08af6f780bc
--- /dev/null
+++ b/pkgs/shells/zsh/zsh-histdb-skim/default.nix
@@ -0,0 +1,31 @@
+{ lib, rustPlatform, fetchFromGitHub, sqlite, pkgconfig, makeWrapper }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "zsh-histdb-skim";
+  version = "0.8.1";
+
+  src = fetchFromGitHub {
+    owner = "m42e";
+    repo = pname;
+    rev = "f00f63f13f69c5d05daf9b9a059b55aa521a53fe";
+    sha256 = "sha256-PF8BxFEyNIe8zTO1CyGjNI8T9RyQ1e53ZlK+/LkOkKM=";
+  };
+  cargoSha256 = "sha256-a5a0JdVVkWrMw3F9mpgkj2US3mS9YHzpdkjgMlep9xw=";
+
+  nativeBuildInputs = [ pkgconfig ];
+  buildInputs = [ sqlite ];
+
+  postInstall = ''
+    # use the vendored zsh script which doesn't support autoupdating; don't
+    # install the one capable of autoupdates.
+    install -D zsh-histdb-skim-vendored.zsh $out/share/zsh/plugins/zsh-histdb-skim/zsh-histdb-skim.zsh
+    chmod +x $out/share/zsh/plugins/zsh-histdb-skim/zsh-histdb-skim.zsh
+  '';
+
+  meta = with lib; {
+    description = "A zsh histdb browser using skim.";
+    homepage = "https://github.com/m42e/zsh-histdb-skim";
+    license = licenses.mit;
+    maintainers = with maintainers; [ sielicki ];
+  };
+}
diff --git a/pkgs/shells/zsh/zsh-histdb/default.nix b/pkgs/shells/zsh/zsh-histdb/default.nix
new file mode 100644
index 000000000000..8c49e837024b
--- /dev/null
+++ b/pkgs/shells/zsh/zsh-histdb/default.nix
@@ -0,0 +1,51 @@
+{ lib, stdenv, fetchFromGitHub, sqlite, coreutils }:
+
+stdenv.mkDerivation rec {
+  pname = "zsh-histdb";
+  version = src.rev;
+
+  src = fetchFromGitHub {
+    owner = "larkery";
+    repo = pname;
+    rev = "30797f0c50c31c8d8de32386970c5d480e5ab35d";
+    sha256 = "sha256-PQIFF8kz+baqmZWiSr+wc4EleZ/KD8Y+lxW2NT35/bg=";
+  };
+
+  strictDeps = true;
+  dontBuild = true;
+
+  # nativeBuildInputs
+  buildInputs = [ sqlite coreutils ];
+
+  installPhase = ''
+    # core plugin zsh functions
+    install -D -t $out/share/zsh/plugins/histdb/ \
+       zsh-histdb.plugin.zsh \
+       sqlite-history.zsh \
+       histdb-interactive.zsh \
+       histdb-migrate \
+       histdb-merge
+
+    # Migrations -- may grow in the future.
+    install -D -t $out/share/zsh/plugins/histdb/db_migrations/ \
+      db_migrations/0to2.sql
+
+    patchShebangs $out/share/zsh/plugins/histdb/histdb-migrate
+    patchShebangs $out/share/zsh/plugins/histdb/histdb-merge
+    substituteInPlace $out/share/zsh/plugins/histdb/histdb-merge \
+        --replace sqlite3 /bin/sqlite3
+    substituteInPlace $out/share/zsh/plugins/histdb/histdb-migrate \
+        --replace sqlite3 /bin/sqlite3
+
+    mkdir -p $out/bin/
+    ln -s $out/share/zsh/plugins/histdb/histdb-migrate $out/bin/histdb-migrate
+    ln -s $out/share/zsh/plugins/histdb/histdb-merge   $out/bin/histdb-merge
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/larkery/zsh-histdb";
+    license = licenses.mit;
+    description = "a small bit of zsh code that stores your history into a sqlite3 database.";
+    maintainers = with maintainers; [ sielicki ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 206ccc82b2fa..16c0b508103a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13260,6 +13260,10 @@ with pkgs;
 
   zsh-git-prompt = callPackage ../shells/zsh/zsh-git-prompt { };
 
+  zsh-histdb = callPackage ../shells/zsh/zsh-histdb { };
+  zsh-histdb-fzf = callPackage ../shells/zsh/zsh-histdb-fzf { };
+  zsh-histdb-skim = callPackage ../shells/zsh/zsh-histdb-skim { };
+
   zsh-history = callPackage ../shells/zsh/zsh-history { };
 
   zsh-history-search-multi-word = callPackage ../shells/zsh/zsh-history-search-multi-word { };
