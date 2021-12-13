From: "davidak" <git@davidak.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fbgrab: init at 1.5
Date: Mon, 13 Dec 2021 07:10:01 +0000
Message-ID: <150506.patch.cd952f279770@nixpkgs.nixlore.dev>
In-Reply-To: <150506@nixpkgs.nixlore.dev>
References: <150506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150506/commits/cd952f2797701d7a806199c7c1e5be6b65a1d98e
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/fbgrab/default.nix | 34 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/tools/graphics/fbgrab/default.nix

diff --git a/pkgs/tools/graphics/fbgrab/default.nix b/pkgs/tools/graphics/fbgrab/default.nix
new file mode 100644
index 000000000000..da4f29a25ac9
--- /dev/null
+++ b/pkgs/tools/graphics/fbgrab/default.nix
@@ -0,0 +1,34 @@
+{ lib, stdenv, fetchFromGitHub, libpng, zlib } :
+
+stdenv.mkDerivation rec {
+  pname = "fbgrab";
+  version = "1.5";
+
+  src = fetchFromGitHub {
+    owner = "GunnarMonell";
+    repo = pname;
+    rev = version;
+    sha256 = "1npn7l8jg0nhjraybjl38v8635zawzmn06ql3hs3vhci1vi1r90r";
+  };
+
+  buildInputs = [
+    libpng
+    zlib
+  ];
+
+  preConfigure = ''
+    substituteInPlace Makefile \
+      --replace "/usr/bin/" "/bin/" \
+      --replace "/usr/share/" "/share/"
+  '';
+
+  makeFlags = [ "DESTDIR=$(out)" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/GunnarMonell/fbgrab";
+    description = "Linux framebuffer screenshot utility";
+    license = licenses.gpl2Only;
+    maintainers = [ maintainers.davidak ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c057511d2cb9..2a7f37ce87b1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -969,6 +969,8 @@ with pkgs;
 
   cope = callPackage ../tools/misc/cope { };
 
+  fbgrab  = callPackage ../tools/graphics/fbgrab { };
+
   gamemode = callPackage ../tools/games/gamemode {
     libgamemode32 = pkgsi686Linux.gamemode.lib;
   };
