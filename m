From: "nixdrin" <146267602+nixdrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gtimelog: install desktop entry
Date: Fri, 06 Oct 2023 15:05:54 +0000
Message-ID: <259395.patch.2157862aeab7@nixpkgs.nixlore.dev>
In-Reply-To: <259395@nixpkgs.nixlore.dev>
References: <259395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259395/commits/2157862aeab7d904d4f303669694a14857c1a510
X-GitHub-Login: nixdrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gt/gtimelog/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/gt/gtimelog/package.nix b/pkgs/by-name/gt/gtimelog/package.nix
index ddcdff2e08a2..05a0c7e3dd99 100644
--- a/pkgs/by-name/gt/gtimelog/package.nix
+++ b/pkgs/by-name/gt/gtimelog/package.nix
@@ -37,6 +37,12 @@ python3Packages.buildPythonApplication rec {
     makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
   '';
 
+  postInstall = ''
+    install -Dm644 gtimelog.desktop $out/share/applications/gtimelog.desktop
+    install -Dm644 src/gtimelog/gtimelog.png $out/share/icons/hicolor/48x48/apps/gtimelog.png
+    install -Dm644 src/gtimelog/gtimelog-large.png $out/share/icons/hicolor/256x256/apps/gtimelog.png
+  '';
+
   meta = with lib; {
     description = "A time tracking app";
     longDescription = ''
