From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oracle: init at 19c
Date: Wed, 21 Jun 2023 14:07:53 +0000
Message-ID: <238996.patch.f412445acad4@nixpkgs.nixlore.dev>
In-Reply-To: <238996@nixpkgs.nixlore.dev>
References: <238996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238996/commits/f412445acad48ea336a565ae5e360097aeb9b7a6
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/oracle/default.nix | 76 +++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  2 +
 2 files changed, 78 insertions(+)
 create mode 100644 pkgs/servers/sql/oracle/default.nix

diff --git a/pkgs/servers/sql/oracle/default.nix b/pkgs/servers/sql/oracle/default.nix
new file mode 100644
index 000000000000..277d2c46471e
--- /dev/null
+++ b/pkgs/servers/sql/oracle/default.nix
@@ -0,0 +1,76 @@
+{ lib, stdenvNoCC, requireFile, unzip, coreutils, perl, xorg, findutils }:
+
+let
+  requireFileMessage = filename: ''
+    A valid Oracle Account is required to download Oracle Software from OTN.
+
+    Download link: https://download.oracle.com/otn/linux/oracle19c/190000/${filename}
+
+    Once the file is downloaded, rename it to ${filename} and then
+    add it to the Nix store with the following command:
+    nix-prefetch-url file:///path/to/${filename}
+  '';
+
+  filename = "LINUX.X64_193000_db_home.zip";
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "oracle";
+  version = "19c";
+
+  src = requireFile {
+    name = filename;
+    sha256 = "1n5878ikaciz4gkg52x2f2cwshmcqn37yv9vxl9s6g8kaz3jk0xs";
+    message = requireFileMessage filename;
+  };
+
+  sourceRoot = ".";
+
+  nativeBuildInputs = [ unzip coreutils ];
+
+  buildInputs = [ ];
+
+  configurePhase = ''
+    runHook preConfigure
+
+    substituteInPlace ./runInstaller --replace "/usr/bin/dirname" "dirname"
+    substituteInPlace ./runInstaller --replace "/bin/uname" "uname"
+    substituteInPlace ./runInstaller --replace "\''${ORACLE_HOME}/perl/bin/perl" "${perl}/bin/perl"
+    substituteInPlace ./bin/commonSetup.sh --replace "/bin/uname" "uname"
+    substituteInPlace ./bin/commonSetup.sh --replace "/usr/bin/whoami" "whoami"
+    substituteInPlace ./bin/commonSetup.sh --replace "/usr/bin/xdpyinfo" "${xorg.xdpyinfo}/bin/xdpyinfo"
+    substituteInPlace ./bin/commonSetup.sh --replace "\''${ORACLE_HOME}/perl/bin/perl" "${perl}/bin/perl"
+    substituteInPlace ./bin/commonSetup.sh --replace "/bin/find" "${findutils}/bin/find"
+    substituteInPlace ./bin/commonSetup.sh --replace "EXEC_PERM=\"false\"" "EXEC_PERM=\"true\""
+
+    runHook postConfigure
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    export ORACLE_BASE=$out/opt/oracle_base
+    export ORACLE_HOME=$ORACLE_BASE/oracle_home
+
+    ./runInstaller -ignorePrereq -waitforcompletion              \
+    oracle.install.option=INSTALL_DB_SWONLY                      \
+    SELECTED_LANGUAGES=en                                        \
+    oracle.install.db.InstallEdition=EE                          \
+    oracle.install.db.OSDBA_GROUP=dba                            \
+    oracle.install.db.OSBACKUPDBA_GROUP=dba                      \
+    oracle.install.db.OSDGDBA_GROUP=dba                          \
+    oracle.install.db.OSKMDBA_GROUP=dba                          \
+    oracle.install.db.OSRACDBA_GROUP=dba                         \
+    SECURITY_UPDATES_VIA_MYORACLESUPPORT=false                   \
+    DECLINE_SECURITY_UPDATES=true
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://www.oracle.com/be/database/";
+    description = "A proprietary multi-model database management system produced and marketed by Oracle Corporation";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ drupol ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ec146342702a..130bb0e43966 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26267,6 +26267,8 @@ with pkgs;
 
   ops = callPackage ../applications/virtualization/ops { };
 
+  oracle = callPackage ../servers/sql/oracle { };
+
   seabios = callPackage ../applications/virtualization/seabios { };
 
   vmfs-tools = callPackage ../tools/filesystems/vmfs-tools { };
