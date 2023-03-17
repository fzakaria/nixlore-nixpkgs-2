From: "Kiran Ostrolenk" <kiran.ostrolenk@codethink.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nu_scripts: init at unstable-2023-03-16
Date: Fri, 17 Mar 2023 13:01:28 +0000
Message-ID: <221649.patch.2707d0e3c827@nixpkgs.nixlore.dev>
In-Reply-To: <221649@nixpkgs.nixlore.dev>
References: <221649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221649/commits/2707d0e3c827c7edd18e7d86b50f5eba51ce9de5
X-GitHub-Login: CardboardTurkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/nushell/nu_scripts/default.nix | 34 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/shells/nushell/nu_scripts/default.nix

diff --git a/pkgs/shells/nushell/nu_scripts/default.nix b/pkgs/shells/nushell/nu_scripts/default.nix
new file mode 100644
index 000000000000..68c5dccd4226
--- /dev/null
+++ b/pkgs/shells/nushell/nu_scripts/default.nix
@@ -0,0 +1,34 @@
+{ lib
+, stdenvNoCC
+, fetchFromGitHub
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "nu_scripts";
+  version = "unstable-2023-03-16";
+
+  src = fetchFromGitHub {
+    owner = "nushell";
+    repo = pname;
+    rev = "00b0039653be5dd2e6567ce8feea82064d27ae11";
+    sha256 = "0m17cj5wzp94f01kwgs1dh76zwsl2irr7b06i9sb5skqxmmdnjnz";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/nu_scripts
+    mv ./* $out/share/nu_scripts
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "A place to share Nushell scripts with each other";
+    homepage = "https://github.com/nushell/nu_scripts";
+    license = lib.licenses.free;
+
+    platforms = lib.platforms.unix;
+    maintainers = [ lib.maintainers.CardboardTurkey ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e7c62d3ee5c0..72fb329da959 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26828,6 +26828,8 @@ with pkgs;
     inherit (darwin.apple_sdk_11_0.frameworks) AppKit Security;
   };
 
+  nu_scripts = callPackage ../shells/nushell/nu_scripts { };
+
   nettools = if stdenv.isLinux
     then callPackage ../os-specific/linux/net-tools { }
     else unixtools.nettools;
