From: "Evils" <evils.devils@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oscilloscope-terminal: init at unstable-2023-05-12
Date: Tue, 09 May 2023 23:30:37 +0000
Message-ID: <230973.patch.160ce95e7568@nixpkgs.nixlore.dev>
In-Reply-To: <230973@nixpkgs.nixlore.dev>
References: <230973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230973/commits/160ce95e75685dd934d4c2d28e9551058cfe3545
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../oscilloscope-terminal/default.nix         | 50 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/applications/terminal-emulators/oscilloscope-terminal/default.nix

diff --git a/pkgs/applications/terminal-emulators/oscilloscope-terminal/default.nix b/pkgs/applications/terminal-emulators/oscilloscope-terminal/default.nix
new file mode 100644
index 000000000000..362f23dd99d4
--- /dev/null
+++ b/pkgs/applications/terminal-emulators/oscilloscope-terminal/default.nix
@@ -0,0 +1,50 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, SDL2
+, bash
+, shell ? bash # dunno how to override this...
+, WIDTH ? 80
+, HEIGHT ? 24
+, BLOCK_SIZE ? 2048
+, BLOCKSFRAME ? 4
+, SAMP_RATE ? 192000
+}:
+
+stdenv.mkDerivation rec {
+  pname = "oscilloscope-terminal";
+  version = "unstable-2023-05-12";
+
+  src = fetchFromGitHub {
+    owner = "arf20";
+    repo = "oscilloscope-terminal";
+    rev = "dad28ec3c4e8c75d1400f387370491f4c868dda9";
+    hash = "sha256-fjM1g6YM6+Sen4/rzNXduuDDVD2eSV+UdDPzJUvW0SY=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [ SDL2 ];
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace "target_link_libraries(oscilloscope-terminal Threads::Threads SDL2main SDL2 GL)" \
+                "target_link_libraries(oscilloscope-terminal Threads::Threads SDL2 GL)"
+
+    substituteInPlace terminal.cpp --replace "/bin/bash" "${shell}${shell.shellPath}"
+
+    substituteInPlace main.hpp --replace "WIDTH   80" "WIDTH   ${toString WIDTH}"
+    substituteInPlace main.hpp --replace "HEIGHT  24" "HEIGHT  ${toString HEIGHT}"
+    substituteInPlace main.hpp --replace "BLOCKSFRAME 4" "BLOCKSFRAME ${toString BLOCKSFRAME}"
+    substituteInPlace main.hpp --replace "BLOCK_SIZE  2048" "BLOCK_SIZE  ${toString BLOCK_SIZE}"
+    substituteInPlace main.hpp --replace "SAMP_RATE   192000" "SAMP_RATE   ${toString SAMP_RATE}"
+  '';
+
+  meta = with lib; {
+    description = "Turns your oscilloscope (+sound card) into a Linux terminal emulator";
+    homepage = "https://github.com/arf20/oscilloscope-terminal";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ evils ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dbca18144b4e..08b8e7e415df 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2617,6 +2617,8 @@ with pkgs;
 
   mrxvt = callPackage ../applications/terminal-emulators/mrxvt { };
 
+  oscilloscope-terminal = callPackage ../applications/terminal-emulators/oscilloscope-terminal { };
+
   roxterm = callPackage ../applications/terminal-emulators/roxterm { };
 
   rxvt = callPackage ../applications/terminal-emulators/rxvt { };
