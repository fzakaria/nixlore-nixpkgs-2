From: =?utf-8?q?Niels_Kristian_Lysh=C3=B8j_Jensen?= <n@nk.je>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] protonvpn-cli-official: init at 3.7.2
Date: Mon, 05 Jul 2021 15:45:16 +0000
Message-ID: <129333.patch.1ab82e9a6bb9@nixpkgs.nixlore.dev>
In-Reply-To: <129333@nixpkgs.nixlore.dev>
References: <129333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129333/commits/1ab82e9a6bb96d0bed95736d0a6ef7ca6d25b05b
X-GitHub-Login: NKJe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../protonvpn-cli-official/default.nix        | 44 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/applications/networking/protonvpn-cli-official/default.nix

diff --git a/pkgs/applications/networking/protonvpn-cli-official/default.nix b/pkgs/applications/networking/protonvpn-cli-official/default.nix
new file mode 100644
index 000000000000..15083363688d
--- /dev/null
+++ b/pkgs/applications/networking/protonvpn-cli-official/default.nix
@@ -0,0 +1,44 @@
+{ lib
+, python3Packages
+, fetchFromGitHub
+, dialog
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "protonvpn-linux-cli-official";
+  version = "3.7.2";
+
+  src = fetchFromGitHub {
+    owner = "ProtonVPN";
+    repo = "linux-cli";
+    rev = version;
+    sha256 = "0n6qn1pqpx4q533h4yz4gz86kzs5hw7hisgazpj7fjirl66f0mlr";
+  };
+
+  propagatedBuildInputs = with python3Packages; [
+    protonvpn-nm-lib
+    pythondialog
+  ] ++ [
+    dialog
+  ];
+
+  strictDeps = false;
+  dontWrapGApps = true;
+
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
+  # HOME is exported to mitigate issues with permissions
+  preCheck = ''
+    export HOME=$TMPDIR
+  '';
+
+  meta = with lib; {
+    description = "ProtonVPN Linux CLI";
+    homepage = "https://github.com/ProtonVPN/linux-cli";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ nkje ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 254651a4f5bf..f83ee79e235b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26439,6 +26439,8 @@ in
 
   protonvpn-cli = callPackage ../applications/networking/protonvpn-cli { };
 
+  protonvpn-cli-official = callPackage ../applications/networking/protonvpn-cli-official { };
+
   protonvpn-gui = callPackage ../applications/networking/protonvpn-gui { };
 
   ps2client = callPackage ../applications/networking/ps2client { };
