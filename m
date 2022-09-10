From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wdomirror: fix failing build
Date: Sat, 10 Sep 2022 12:30:21 +0000
Message-ID: <190670.patch.546066a38ffb@nixpkgs.nixlore.dev>
In-Reply-To: <190670@nixpkgs.nixlore.dev>
References: <190670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190670/commits/546066a38ffbf2f7cf1c772993c9cbb6658930b1
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/wayland/wdomirror/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/tools/wayland/wdomirror/default.nix b/pkgs/tools/wayland/wdomirror/default.nix
index 5d69ce66f6d4..10facbca50c1 100644
--- a/pkgs/tools/wayland/wdomirror/default.nix
+++ b/pkgs/tools/wayland/wdomirror/default.nix
@@ -40,8 +40,14 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
+  postPatch = ''
+    substituteInPlace meson.build \
+      --replace "werror=true" "werror=false"
+  '';
+
   meta = with lib; {
     description = "Mirrors an output of a wlroots compositor to a window";
+    homepage = "https://github.com/progandy/wdomirror";
     license = licenses.mit;
     platforms = platforms.unix;
     maintainers = with maintainers; [ jpas ];
