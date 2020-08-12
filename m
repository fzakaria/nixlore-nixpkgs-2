From: "Vladimir Serov" <me@cab404.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] osu: init at 2020.806.0
Date: Wed, 12 Aug 2020 13:51:34 +0000
Message-ID: <95256.patch.98a40e50ebce@nixpkgs.nixlore.dev>
In-Reply-To: <95256@nixpkgs.nixlore.dev>
References: <95256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95256/commits/98a40e50ebce3ed5e36365b825b75be4136102e3
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/osu/default.nix      | 33 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/games/osu/default.nix

diff --git a/pkgs/games/osu/default.nix b/pkgs/games/osu/default.nix
new file mode 100644
index 000000000000..231210846fe1
--- /dev/null
+++ b/pkgs/games/osu/default.nix
@@ -0,0 +1,33 @@
+{ appimageTools, stdenv, lib, fetchurl }:
+let
+  name = "osu";
+  version = "2020.806.0";
+
+  src = fetchurl {
+    url = "https://github.com/ppy/osu/releases/download/${version}/osu.AppImage";
+    sha256 = "04a1sskp0h9bakvx79n0nay77kp6liadahhycr0pgjfhyy7wwk47";
+  };
+
+  unpacked = appimageTools.extractType2 {
+    inherit name src;
+  };
+
+in appimageTools.wrapType2 {
+  inherit name src;
+
+  extraInstallCommands = ''
+    install -m 444 -D ${unpacked}/osu!.desktop $out/share/applications/osu!.desktop
+    install -m 444 -D ${unpacked}/osu!.png $out/share/applications/osu!.png
+  '';
+
+  extraPkgs = pkgs: [ pkgs.icu ];
+
+  meta = with lib; {
+    description = "rhythm is just a click away";
+    homepage = "https://osu.ppy.sh";
+    license = licenses.mit;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ cab404 ];
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 878615936ce5..ea14cf86c8a9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9856,6 +9856,8 @@ in
 
   ocropus = callPackage ../applications/misc/ocropus { };
 
+  osu = callPackage ../games/osu { };
+
   pachyderm = callPackage ../applications/networking/cluster/pachyderm { };
 
   php = php74;
