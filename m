From: "Quoorex" <46283604+Quoorex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pokemon-colorscripts: init at 2022-11-08
Date: Wed, 09 Nov 2022 20:29:46 +0000
Message-ID: <200428.patch.b03027dd45dd@nixpkgs.nixlore.dev>
In-Reply-To: <200428@nixpkgs.nixlore.dev>
References: <200428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200428/commits/b03027dd45dd8e8765ddf1363cbc2fa2e6bb7f4b
X-GitHub-Login: Quoorex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 ++++
 .../misc/pokemon-colorscripts/default.nix     | 36 +++++++++++++++++++
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/applications/misc/pokemon-colorscripts/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 99907a6877f8..f5ab27c5f314 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -11282,6 +11282,12 @@
     githubId = 18196237;
     name = "Quentin Inkling";
   };
+  quoorex = {
+    email = "nix-maintainer@jz.meteor.li";
+    github = "Quoorex";
+    githubId = 46283604;
+    name = "Quoorex";
+  };
   qyliss = {
     email = "hi@alyssa.is";
     github = "alyssais";
diff --git a/pkgs/applications/misc/pokemon-colorscripts/default.nix b/pkgs/applications/misc/pokemon-colorscripts/default.nix
new file mode 100644
index 000000000000..4d546c6cf945
--- /dev/null
+++ b/pkgs/applications/misc/pokemon-colorscripts/default.nix
@@ -0,0 +1,36 @@
+{ lib, stdenv, fetchFromGitLab, python3 }:
+stdenv.mkDerivation rec {
+  pname = "pokemon-colorscripts";
+  version = "2022-11-08";
+
+  src = fetchFromGitLab {
+    owner = "phoneybadger";
+    repo = "pokemon-colorscripts";
+    rev = "0483c85b93362637bdd0632056ff986c07f30868";
+    hash = "sha256-rj0qKYHCu9SyNsj1PZn1g7arjcHuIDGHwubZg/yJt7A=";
+  };
+
+  buildInputs = [ python3 ];
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    mkdir -p $out/{bin,etc,share/man/man1}
+    mkdir $out/etc/pokemon-colorscripts
+    cp pokemon-colorscripts.py $out/etc/pokemon-colorscripts/
+    cp pokemon.json $out/etc/pokemon-colorscripts/
+    cp -r colorscripts $out/etc/pokemon-colorscripts/
+    cp pokemon-colorscripts.1 $out/share/man/man1
+    # symlink the binary to bin/
+    ln -s $out/etc/pokemon-colorscripts/pokemon-colorscripts.py $out/bin/pokemon-colorscripts
+  '';
+
+  meta = with lib; {
+    description = "CLI utility to print out images of pokemon to terminal";
+    homepage = "https://gitlab.com/phoneybadger/pokemon-colorscripts";
+    license = licenses.mit;
+    maintainers = [ maintainers.quoorex ];
+    platforms = platforms.all;
+  };
+}
