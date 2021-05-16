From: =?utf-8?q?Albin_Otterh=C3=A4ll?= <dev@a12l.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] pipeworld: init at 0.0.0+unstable=2021-05-27
Date: Sun, 16 May 2021 20:29:48 +0000
Message-ID: <123287.patch.97f534609018@nixpkgs.nixlore.dev>
In-Reply-To: <123287@nixpkgs.nixlore.dev>
References: <123287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123287/commits/97f534609018b022ceaf11eb9939f9950194ceb2
X-GitHub-Login: a12l
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/pipeworld/default.nix     | 74 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 76 insertions(+)
 create mode 100644 pkgs/applications/window-managers/pipeworld/default.nix

diff --git a/pkgs/applications/window-managers/pipeworld/default.nix b/pkgs/applications/window-managers/pipeworld/default.nix
new file mode 100644
index 000000000000..8aa9324cdad0
--- /dev/null
+++ b/pkgs/applications/window-managers/pipeworld/default.nix
@@ -0,0 +1,74 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, makeDesktopItem
+, copyDesktopItems
+, runtimeShell
+, bash
+, arcan
+, makeWrapper
+, withXarcan ? true
+, xarcan
+}:
+
+stdenv.mkDerivation rec {
+  pname = "pipeworld";
+  version = "0.0.0+unstable=2021-05-27";
+
+  src = fetchFromGitHub {
+    owner = "letoram";
+    repo = pname;
+    rev = "c26df9ca0225ce2fd4f89e7ec59d4ab1f94a4c2e";
+    sha256 = "sha256-RkDAbM1q4o61RGPLPLXHLvbvClp+bfjodlWgUGoODzA=";
+  };
+
+  buildInputs = [
+    arcan
+    makeWrapper
+  ] ++ lib.optionals withXarcan [
+    xarcan
+  ];
+
+  nativeBuildInputs = [
+    copyDesktopItems
+  ];
+
+  desktopItem = makeDesktopItem {
+    name = pname;
+    desktopName = "Pipeworld";
+    exec = pname;
+    comment = "Zooming-Tiling window manager for Arcan";
+    type = "Application";
+    terminal = "false";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir --parents $out/bin $out/share/${pname}
+
+    # Copy appl's source
+    cp --recursive ./pipeworld/* $out/share/${pname}/
+
+    # Add command
+    echo "#!${runtimeShell}
+
+    exec arcan $out/share/${pname}" > $out/bin/${pname}
+    chmod +x $out/bin/${pname}
+
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    wrapProgram $out/bin/${pname} --prefix PATH : ${lib.makeBinPath [ arcan ]}
+  '';
+
+  meta = with lib; {
+    description = "A dataflow programming and desktop environment";
+    homepage = "https://github.com/letoram/pipeworld";
+    changelog = "https://github.com/letoram/pipeworld/releases/tag/${version}";
+    license = licenses.bsd3;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ a12l ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fb498423785d..e58e52baaaff 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7935,6 +7935,8 @@ in
 
   pirate-get = callPackage ../tools/networking/pirate-get { };
 
+  pipeworld = callPackage ../applications/window-managers/pipeworld { };
+
   pipr = callPackage ../applications/misc/pipr { };
 
   pipreqs = callPackage ../tools/misc/pipreqs { };
