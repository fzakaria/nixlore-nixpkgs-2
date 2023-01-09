From: "Stefan Tatschner" <stefan@rumpelsepp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oscclip: init at 0.4.1
Date: Mon, 09 Jan 2023 13:12:55 +0000
Message-ID: <209874.patch.6515dd055fa0@nixpkgs.nixlore.dev>
In-Reply-To: <209874@nixpkgs.nixlore.dev>
References: <209874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209874/commits/6515dd055fa085207a8584881339248621da4aeb
X-GitHub-Login: rumpelsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix     |  6 +++++
 pkgs/tools/misc/oscclip/default.nix | 38 +++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  2 ++
 3 files changed, 46 insertions(+)
 create mode 100644 pkgs/tools/misc/oscclip/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 169663a2f573..ef4e0a5c47a5 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -16225,4 +16225,10 @@
     github = "ziguana";
     githubId = 45833444;
   };
+  rumpelsepp = {
+    name = "Stefan Tatschner";
+    email = "stefan@rumpelsepp.org";
+    github = "rumpelsepp";
+    githubId = 1961699;
+  };
 }
diff --git a/pkgs/tools/misc/oscclip/default.nix b/pkgs/tools/misc/oscclip/default.nix
new file mode 100644
index 000000000000..bb22ba4c7409
--- /dev/null
+++ b/pkgs/tools/misc/oscclip/default.nix
@@ -0,0 +1,38 @@
+{ lib
+, fetchFromGitHub
+, python3
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "oscclip";
+  version = "0.4.1";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "rumpelsepp";
+    repo = pname;
+    rev = "refs/tags/v${version}";
+    hash = "sha256-WQvZn+SWamEqEXPutIZVDZTIczybtHUG9QsN8XxUeg8=";
+  };
+
+  disabled = python3.pkgs.pythonOlder "3.10";
+
+  nativeBuildInputs = with python3.pkgs; [
+    poetry-core
+  ];
+
+  pythonImportsCheck = [
+    "oscclip"
+  ];
+
+  preCheck = ''
+    export PATH=$out/bin:$PATH
+  '';
+
+  meta = with lib; {
+    description = "Utilities to access the clipboard via OSC52";
+    homepage = "https://github.com/rumpelsepp/oscclip";
+    license = with licenses; [ gpl3Plus ];
+    maintainers = with maintainers; [ rumpelsepp ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5971d6bbb3ae..c58d18364a8e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38452,4 +38452,6 @@ with pkgs;
   alsa-scarlett-gui = callPackage ../applications/audio/alsa-scarlett-gui { };
 
   tuner = callPackage ../applications/audio/tuner { };
+
+  oscclip = callPackage ../tools/misc/oscclip { };
 }
