From: "magnouvean" <c6af1d08-d039-472f-b890-6eaf2e96e961@anonaddy.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tessen: init at 2.1.2
Date: Wed, 17 Aug 2022 16:46:19 +0000
Message-ID: <187148.patch.9ba64cc54fd8@nixpkgs.nixlore.dev>
In-Reply-To: <187148@nixpkgs.nixlore.dev>
References: <187148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187148/commits/9ba64cc54fd8395c81ab85b3d40c410bc5ce748b
X-GitHub-Login: magnouvean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/tessen/default.nix | 53 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/applications/misc/tessen/default.nix

diff --git a/pkgs/applications/misc/tessen/default.nix b/pkgs/applications/misc/tessen/default.nix
new file mode 100644
index 000000000000..2bb41dc48999
--- /dev/null
+++ b/pkgs/applications/misc/tessen/default.nix
@@ -0,0 +1,53 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, libnotify
+, makeWrapper
+, pass
+, wl-clipboard
+, wtype
+, rofi
+, backend ? rofi
+}:
+
+stdenv.mkDerivation rec {
+  pname = "tessen";
+  version = "2.1.2";
+
+  src = fetchFromGitHub {
+    owner = "ayushnix";
+    repo = "tessen";
+    rev = "v${version}";
+    sha256 = "sha256-MkZM/Au0nC2DPkgGDH5XuSJcGfwOtcjFHvMQhKfqSgY=";
+  };
+
+  dontBuild = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp -a tessen $out/bin/tessen
+  '';
+
+  fixupPhase = let
+    wrapperPath = lib.makeBinPath [
+      backend
+      libnotify
+      pass
+      wl-clipboard
+      wtype
+    ];
+  in ''
+    patchShebangs $out/bin
+    wrapProgram $out/bin/tessen --prefix PATH : ${wrapperPath}
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/ayushnix/tessen";
+    description = "An interactive menu to autotype and copy pass and gopass data";
+    license = licenses.gpl2Plus;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ magnouvean ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 350ccfaf020c..798dbcdf9d36 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36269,6 +36269,8 @@ with pkgs;
 
   teseq = callPackage ../applications/misc/teseq {  };
 
+  tessen = callPackage ../applications/misc/tessen { };
+
   ape = callPackage ../applications/misc/ape { };
   attemptoClex = callPackage ../applications/misc/ape/clex.nix { };
   apeClex = callPackage ../applications/misc/ape/apeclex.nix { };
