From: "Claudio Maggioni (maggicl)" <maggicl@kolabnow.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] autosuspend: init at 3.1.3
Date: Mon, 02 Aug 2021 11:15:38 +0000
Message-ID: <132407.patch.05d2e7954597@nixpkgs.nixlore.dev>
In-Reply-To: <132407@nixpkgs.nixlore.dev>
References: <132407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132407/commits/05d2e7954597dd64d5b2e476263b085fb67afd19
X-GitHub-Login: maggicl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/autosuspend.nix | 46 ++++++++++++++
 pkgs/tools/misc/autosuspend/default.nix     | 70 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 +
 3 files changed, 118 insertions(+)
 create mode 100644 nixos/modules/services/misc/autosuspend.nix
 create mode 100644 pkgs/tools/misc/autosuspend/default.nix

diff --git a/nixos/modules/services/misc/autosuspend.nix b/nixos/modules/services/misc/autosuspend.nix
new file mode 100644
index 000000000000..d5591a9aa566
--- /dev/null
+++ b/nixos/modules/services/misc/autosuspend.nix
@@ -0,0 +1,46 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.autosuspend;
+  settingsFormat = pkgs.formats.ini {};
+in {
+  options.services.autosuspend = {
+    enable = mkEnableOption "the autosuspend service";
+
+    settings = mkOption {
+      type = settingsFormat.type;
+      default = {};
+      description = ''
+        Configuration for autosuspend, see
+        <link xlink:href="https://autosuspend.readthedocs.io/en/latest/configuration_file.html"/>
+        for supported settings.
+      '';
+    };
+
+    loggingSettings = mkOption {
+      type = settingsFormat.type;
+      default = {};
+      description = ''
+        Configuration for autosuspend logs, see
+        <link xlink:href="https://autosuspend.readthedocs.io/en/latest/configuration_file.html"/>
+        for supported settings.
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+    environment.etc."autosuspend.conf".source =
+      settingsFormat.generate "autosuspend.conf" cfg.settings;
+
+    environment.etc."autosuspend-logging.conf".source =
+      settingsFormat.generate "autosuspend-logging.conf" cfg.loggingSettings;
+
+    systemd = {
+      packages = [ pkgs.autosuspend ];
+      # https://github.com/NixOS/nixpkgs/issues/81138
+      services.autosuspend.wantedBy = [ "multi-user.target" ];
+    };
+  };
+}
diff --git a/pkgs/tools/misc/autosuspend/default.nix b/pkgs/tools/misc/autosuspend/default.nix
new file mode 100644
index 000000000000..790de1ebf772
--- /dev/null
+++ b/pkgs/tools/misc/autosuspend/default.nix
@@ -0,0 +1,70 @@
+{ lib
+, stdenv
+, pkgs
+, python3
+, installShellFiles
+, fetchFromGitHub
+}:
+
+with python3.pkgs; buildPythonApplication rec {
+  pname = "autosuspend";
+  version = "3.1.3";
+
+  src = fetchFromGitHub {
+    owner = "languitar";
+    repo = "autosuspend";
+    rev = "v${version}";
+    sha256 = "0lms0q5nmywlxph3qqh7vp13pcj49l1fh0yxl23ljfnl5v9lwhjl";
+  };
+
+  propagatedBuildInputs = [
+    dbus-python
+    mpd2
+    requests
+    lxml
+    icalendar
+    dateutil
+    tzlocal
+    freezegun
+    jsonpath-ng
+    portalocker
+    psutil
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  buildInputs = [
+    sphinx
+    sphinx-issues
+    sphinx-autodoc-typehints
+    sphinxcontrib-plantuml
+    recommonmark
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+    pytest-cov
+    pytest-datadir
+    pytest-mock
+    pytest-httpserver
+    python-dbusmock
+  ];
+
+  disabledTests = [
+    "TestXIdleTime" # doesn't like $HOME of build user
+    "TestNetworkMixin" # requires network
+  ];
+
+  postInstall = ''
+    ${python3.interpreter} setup.py build_sphinx -a -b man
+    installManPage doc/build/man/{autosuspend.1,autosuspend.conf.5}
+  '';
+
+  meta = with lib; {
+    homepage = "https://autosuspend.readthedocs.io";
+    description = "Python daemon that suspends a system if certain conditions are met, or not met";
+    license = licenses.gpl2;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ maggicl ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 295755039c6b..123c9a873d20 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -869,6 +869,8 @@ with pkgs;
 
   auditwheel = callPackage ../tools/package-management/auditwheel { };
 
+  autosuspend = callPackage ../tools/misc/autosuspend { };
+
   amidst = callPackage ../tools/games/minecraft/amidst { };
 
   gamemode = callPackage ../tools/games/gamemode {
