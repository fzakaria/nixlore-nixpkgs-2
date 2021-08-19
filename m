From: "Sumner Evans" <me@sumnerevans.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linkedin-matrix: init at v0.5.1
Date: Thu, 19 Aug 2021 15:18:45 +0000
Message-ID: <134816.patch.211a7b0039d2@nixpkgs.nixlore.dev>
In-Reply-To: <134816@nixpkgs.nixlore.dev>
References: <134816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134816/commits/211a7b0039d2c749531c5117e990ccf59191773f
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/linkedin-matrix/default.nix | 57 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/servers/linkedin-matrix/default.nix

diff --git a/pkgs/servers/linkedin-matrix/default.nix b/pkgs/servers/linkedin-matrix/default.nix
new file mode 100644
index 000000000000..464349ccbcfd
--- /dev/null
+++ b/pkgs/servers/linkedin-matrix/default.nix
@@ -0,0 +1,57 @@
+{ lib, python3, fetchFromGitLab }:
+
+with python3.pkgs;
+
+buildPythonPackage rec {
+  pname = "linkedin-matrix";
+  version = "0.5.1";
+  format = "pyproject";
+
+  src = fetchFromGitLab {
+    owner = "beeper";
+    repo = "linkedin";
+    rev = "v${version}";
+    sha256 = "sha256-o4EUwkf/6BXL5oFOciyVbYHuVHCIEoZmd4QZjCRWYko=";
+  };
+
+  nativeBuildInputs = [
+    poetry
+  ];
+
+  propagatedBuildInputs = [
+    asyncpg
+    CommonMark
+    linkedin-messaging
+    mautrix
+    pillow
+    prometheus-client
+    python-olm
+    python_magic
+    ruamel-yaml
+    systemd
+    unpaddedbase64
+  ];
+
+  postInstall = ''
+    mkdir -p $out/bin
+
+    # Make a little wrapper for running linkedin-matrix with its dependencies
+    echo "$linkedinMatrixScript" > $out/bin/linkedin-matrix
+    echo "#!/bin/sh
+      exec python -m linkedin_matrix \"\$@\"
+    " > $out/bin/linkedin-matrix
+    chmod +x $out/bin/linkedin-matrix
+    wrapProgram $out/bin/linkedin-matrix \
+      --prefix PATH : ${lib.makeBinPath [ python3 ]} \
+      --set PYTHONPATH "$PYTHONPATH"
+  '';
+
+  pythonImportsCheck = [ "linkedin_matrix" ];
+
+  meta = with lib; {
+    description = "A LinkedIn Messaging <-> Matrix bridge.";
+    homepage = "https://gitlab.com/beeper/linkedin";
+    license = licenses.asl20;
+    maintainers = [ maintainers.sumnerevans ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5eaea3f72f88..5f682a173087 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7066,6 +7066,8 @@ with pkgs;
 
   limesurvey = callPackage ../servers/limesurvey { };
 
+  linkedin-matrix = callPackage ../servers/linkedin-matrix { };
+
   linuxquota = callPackage ../tools/misc/linuxquota { };
 
   liquidctl = with python3Packages; toPythonApplication liquidctl;
