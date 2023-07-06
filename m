From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mac-telnet: init at 0.4.4
Date: Thu, 06 Jul 2023 13:25:48 +0000
Message-ID: <241923.patch.aa8b852f9beb@nixpkgs.nixlore.dev>
In-Reply-To: <241923@nixpkgs.nixlore.dev>
References: <241923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241923/commits/aa8b852f9beb153d48e7485f574d678fd2616f44
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/mac-telnet/default.nix | 50 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/tools/networking/mac-telnet/default.nix

diff --git a/pkgs/tools/networking/mac-telnet/default.nix b/pkgs/tools/networking/mac-telnet/default.nix
new file mode 100644
index 000000000000..c48739fc9351
--- /dev/null
+++ b/pkgs/tools/networking/mac-telnet/default.nix
@@ -0,0 +1,50 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, autoreconfHook
+, gettext
+}:
+
+stdenv.mkDerivation rec {
+  pname = "mac-telnet";
+  version = "0.4.4";
+
+  src = fetchFromGitHub {
+    owner = "haakonnessjoen";
+    repo = "MAC-Telnet";
+    rev = "v${version}";
+    hash = "sha256-ZBJ3GTTXV14DMcKZWkhNDfOzsL+cCahBzTtnJsRvw/w=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+  ];
+
+  buildInputs = [
+    gettext
+  ];
+
+  patchPhase = ''
+    runHook prePatch
+
+    # Remove unnecessary chmodding from Makefile
+    head -1 config/Makefile.am > config/Makefile.am
+
+    runHook postPatch
+  '';
+
+  fixupPhase = ''
+    runHook preFixup
+
+    rm -rf $out/sbin
+
+    runHook postFixup
+  '';
+
+  meta = with lib; {
+    description = "Open source MAC Telnet client and server for connecting to Microtik RouterOS routers and Posix machines via MAC address";
+    homepage = "https://github.com/haakonnessjoen/MAC-Telnet";
+    license = licenses.gpl2Only;
+    maintainers = with maintainers; [ matthewcroughan ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 96bfabf69acf..29212873e1fd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8585,6 +8585,8 @@ with pkgs;
 
   mac-fdisk = callPackage ../tools/system/mac-fdisk { };
 
+  mac-telnet = callPackage ../tools/networking/mac-telnet { };
+
   partclone = callPackage ../tools/backup/partclone { };
 
   partimage = callPackage ../tools/backup/partimage { };
