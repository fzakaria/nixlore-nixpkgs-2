From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nccm: init at 1.3.0
Date: Wed, 20 Sep 2023 18:38:06 +0000
Message-ID: <256344.patch.4ccf3067062c@nixpkgs.nixlore.dev>
In-Reply-To: <256344@nixpkgs.nixlore.dev>
References: <256344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256344/commits/4ccf3067062cabbe34c3c99e7f191c1569b82f97
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nc/nccm/package.nix | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/nc/nccm/package.nix

diff --git a/pkgs/by-name/nc/nccm/package.nix b/pkgs/by-name/nc/nccm/package.nix
new file mode 100644
index 000000000000..aed832e2afb3
--- /dev/null
+++ b/pkgs/by-name/nc/nccm/package.nix
@@ -0,0 +1,31 @@
+{ lib, python3, fetchFromGitHub }:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "nccm";
+  version = "1.3.0";
+  format = "other";
+  src = fetchFromGitHub {
+    owner = "flyingrhinonz";
+    repo = "nccm";
+    rev = version;
+    hash = "sha256-1leAyYrkilPjHt3R6AKtGXBDmXfERpH8Y4BhzToGWEs=";
+  };
+  propagatedBuildInputs = with python3.pkgs; [ pyyaml ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp nccm/nccm $out/bin
+
+    runHook postInstall
+  '';
+
+  meta = {
+    mainProgram = "nccm";
+    maintainers = with lib.maintainers; [ antonmosich ];
+    license = lib.licenses.gpl3;
+    description = "Simple yet powerful ncurses ssh connection manager";
+    homepage = "https://github.com/flyingrhinonz/nccm";
+  };
+}
