From: =?utf-8?q?Albin_Otterh=C3=A4ll?= <dev@a12l.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] durden: init at 0.6.1+unstable=2021-06-25
Date: Sun, 16 May 2021 20:29:47 +0000
Message-ID: <123287.patch.090000c06422@nixpkgs.nixlore.dev>
In-Reply-To: <123287@nixpkgs.nixlore.dev>
References: <123287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123287/commits/090000c0642293b2e5ea3783a548080eb0b3f530
X-GitHub-Login: a12l
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/durden/default.nix | 74 ++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  2 +
 2 files changed, 76 insertions(+)
 create mode 100644 pkgs/desktops/durden/default.nix

diff --git a/pkgs/desktops/durden/default.nix b/pkgs/desktops/durden/default.nix
new file mode 100644
index 000000000000..a17cebb5b015
--- /dev/null
+++ b/pkgs/desktops/durden/default.nix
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
+  pname = "durden";
+  version = "0.6.1+unstable=2021-06-25";
+
+  src = fetchFromGitHub {
+    owner = "letoram";
+    repo = pname;
+    rev = "fb618fccc57a68b6ce933b4df5822acd1965d591";
+    sha256 = "sha256-PovI837Xca4wV0g0s4tYUMFGVUDf+f8HcdvM1+0aDxk=";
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
+    desktopName = "Durden";
+    exec = pname;
+    comment = "Desktop environment for Arcan";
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
+    cp --recursive ./durden/* $out/share/${pname}/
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
+    description = "A desktop environment for the Arcan Display Server";
+    homepage = "https://github.com/letoram/durden";
+    changelog = "https://github.com/letoram/durden/releases/tag/${version}";
+    license = licenses.bsd3;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ a12l ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a21ceee56477..fb498423785d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28671,6 +28671,8 @@ in
 
   duckmarines = callPackage ../games/duckmarines { love = love_0_10; };
 
+  durden = callPackage ../desktops/durden { };
+
   dwarf-fortress-packages = recurseIntoAttrs (callPackage ../games/dwarf-fortress { });
 
   dwarf-fortress = dwarf-fortress-packages.dwarf-fortress;
