From: "nviets" <nathan.viets@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] put quarto in propagatedBuildInputs
Date: Mon, 24 Jul 2023 23:51:18 +0000
Message-ID: <245269.patch.bd173f3b18ae@nixpkgs.nixlore.dev>
In-Reply-To: <245269@nixpkgs.nixlore.dev>
References: <245269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245269/commits/bd173f3b18ae6ea2d8c8168406dd97ff94173110
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/rstudio/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/editors/rstudio/default.nix b/pkgs/applications/editors/rstudio/default.nix
index 99ec679d75ce..72aa26c0c14a 100644
--- a/pkgs/applications/editors/rstudio/default.nix
+++ b/pkgs/applications/editors/rstudio/default.nix
@@ -120,6 +120,10 @@ in
       qtwebchannel
     ]);
 
+    propagatedBuildInputs = [
+      quarto
+    ];
+
     cmakeFlags = [
       "-DRSTUDIO_TARGET=${if server then "Server" else "Desktop"}"
       "-DCMAKE_BUILD_TYPE=Release"
