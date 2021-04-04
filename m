From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] Update pkgs/applications/audio/mousai/default.nix
Date: Sun, 04 Apr 2021 19:42:44 +0000
Message-ID: <118498.patch.a3a134dcbcb4@nixpkgs.nixlore.dev>
In-Reply-To: <118498@nixpkgs.nixlore.dev>
References: <118498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118498/commits/a3a134dcbcb422ca26d4b6ce598216e8fb4e9e08
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mousai/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/audio/mousai/default.nix b/pkgs/applications/audio/mousai/default.nix
index 87bd51c0eef1..884a739aa5fc 100644
--- a/pkgs/applications/audio/mousai/default.nix
+++ b/pkgs/applications/audio/mousai/default.nix
@@ -24,6 +24,11 @@ python3.pkgs.buildPythonApplication rec {
     sha256 = "10g3wj9yy15yzyfa1l96i97i3k6blm064p49hn7hp001cmc3w045";
   };
 
+  postPatch = ''
+    chmod +x build-aux/meson/postinstall.py
+    patchShebangs build-aux/meson/postinstall.py
+  '';
+
   nativeBuildInputs = [
     meson
     ninja
