From: "Ian McFarlane" <i.mcfarlane2002@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] emptty: add the-argus as maintainer to wrapper
Date: Sun, 02 Apr 2023 15:57:03 +0000
Message-ID: <224378.patch.4057db044ef9@nixpkgs.nixlore.dev>
In-Reply-To: <224378@nixpkgs.nixlore.dev>
References: <224378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224378/commits/4057db044ef9d6e6621a92504dd7d3201b5abb51
X-GitHub-Login: the-argus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/display-managers/emptty/wrapper.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/applications/display-managers/emptty/wrapper.nix b/pkgs/applications/display-managers/emptty/wrapper.nix
index df88a99aec2f..abe161e20cf1 100644
--- a/pkgs/applications/display-managers/emptty/wrapper.nix
+++ b/pkgs/applications/display-managers/emptty/wrapper.nix
@@ -1,4 +1,5 @@
 { stdenvNoCC
+, stdenv
 , makeWrapper
 , emptty-unwrapped
 , additionalPathEntries ? [ ]
@@ -38,4 +39,13 @@ stdenvNoCC.mkDerivation {
         $out/bin/emptty \
         --prefix PATH ":" ${runtimePath}
   '';
+
+  meta = with lib; {
+    description = "Dead simple CLI Display Manager on TTY";
+    homepage = "https://github.com/tvrzna/emptty";
+    license = licenses.mit;
+    maintainers = with maintainers; [ the-argus ];
+    # many undefined functions
+    broken = stdenv.isDarwin;
+  };
 }
