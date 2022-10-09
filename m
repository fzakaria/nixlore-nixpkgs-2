From: "Tyler Langlois" <tjl@byu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rofi-ttv: init at 20210113
Date: Sun, 09 Oct 2022 20:03:03 +0000
Message-ID: <195276.patch.44a3d29a1e67@nixpkgs.nixlore.dev>
In-Reply-To: <195276@nixpkgs.nixlore.dev>
References: <195276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195276/commits/44a3d29a1e67dd64bc742e72a6bbd9a47d1d5566
X-GitHub-Login: tylerjl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/rofi-ttv/default.nix | 44 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/applications/misc/rofi-ttv/default.nix

diff --git a/pkgs/applications/misc/rofi-ttv/default.nix b/pkgs/applications/misc/rofi-ttv/default.nix
new file mode 100644
index 000000000000..992526e17945
--- /dev/null
+++ b/pkgs/applications/misc/rofi-ttv/default.nix
@@ -0,0 +1,44 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, makeWrapper
+
+, curl
+, jq
+, mpv
+, rofi-unwrapped
+, youtube-dl
+}:
+
+stdenv.mkDerivation rec {
+  pname = "rofi-ttv";
+  version = "20210113";
+
+  src = fetchFromGitHub {
+    owner = "loiccoyle";
+    repo = pname;
+    rev = "e9c722481b740196165f840771b3ae58b7291694";
+    sha256 = "sha256-1cvjxulpfOIwipLBa9me4YGLVxSXOAsrFvFq/Q5y0tQ=";
+  };
+
+  dontBuild = true;
+  nativeBuildInputs = [ makeWrapper ];
+  installPhase = ''
+    install -vd $out/bin
+    install -vm 755 rofi-ttv $out/bin
+  '';
+  wrapperPath = with lib; makeBinPath [
+    curl jq mpv rofi-unwrapped youtube-dl
+  ];
+  fixupPhase = ''
+    patchShebangs $out/bin
+    wrapProgram $out/bin/rofi-ttv --prefix PATH : "${wrapperPath}"
+  '';
+
+  meta = with lib ; {
+    description = "Dynamic menu interface for Twitch";
+    homepage = "https://github.com/loiccoyle/rofi-ttv";
+    license = licenses.mit;
+    maintainers = with maintainers; [ tylerjl ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 383eba56b826..8c34b00521d3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30055,6 +30055,8 @@ with pkgs;
 
   rofi-top = callPackage ../applications/misc/rofi-top { };
 
+  rofi-ttv = callPackage ../applications/misc/rofi-ttv { };
+
   rofi-vpn = callPackage ../applications/networking/rofi-vpn { };
 
   ympd = callPackage ../applications/audio/ympd { };
