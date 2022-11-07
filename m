From: "Daniel Siepmann" <coding@daniel-siepmann.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] purple-mattermost: init at v2.1
Date: Mon, 07 Nov 2022 08:34:53 +0000
Message-ID: <199991.patch.f8a357f53285@nixpkgs.nixlore.dev>
In-Reply-To: <199991@nixpkgs.nixlore.dev>
References: <199991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199991/commits/f8a357f53285a5a0137b2367da129df9258947fb
X-GitHub-Login: DanielSiepmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../purple-mattermost/default.nix             | 36 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-mattermost/default.nix

diff --git a/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-mattermost/default.nix b/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-mattermost/default.nix
new file mode 100644
index 000000000000..815ed570d3bd
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-mattermost/default.nix
@@ -0,0 +1,36 @@
+{ stdenv, fetchFromGitHub, lib, git,
+  pidgin, glib, json-glib,
+  # markdown implementation
+  discount
+}:
+
+stdenv.mkDerivation rec {
+  pname = "purple-mattermost";
+  version = "v2.1";
+  src = fetchFromGitHub {
+    owner = "EionRobb";
+    repo = pname;
+    rev = version;
+    leaveDotGit = true;
+    sha256 = "sha256-/lFGr6s4R/LQ2N60b6lJwQjjIoZxZTiKupmHV1APl9A=";
+  };
+
+  PKG_CONFIG_PURPLE_PLUGINDIR = "${placeholder "out"}/lib/purple-2";
+  PKG_CONFIG_PURPLE_DATAROOTDIR = "${placeholder "out"}/share";
+
+  nativeBuildInputs = [
+    git
+    glib
+    json-glib
+    discount
+    pidgin
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/EionRobb/purple-mattermost";
+    description = "Plugin for Pidgin which adds support for Mattermost";
+    license = licenses.gpl3;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ danielsiepmann ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b2b5555d7733..d7b1b4646919 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31208,6 +31208,8 @@ with pkgs;
 
   purple-matrix = callPackage ../applications/networking/instant-messengers/pidgin-plugins/purple-matrix { };
 
+  purple-mattermost = callPackage ../applications/networking/instant-messengers/pidgin-plugins/purple-mattermost { };
+
   purple-mm-sms = callPackage ../applications/networking/instant-messengers/pidgin-plugins/purple-mm-sms { };
 
   purple-plugin-pack = callPackage ../applications/networking/instant-messengers/pidgin-plugins/purple-plugin-pack { };
