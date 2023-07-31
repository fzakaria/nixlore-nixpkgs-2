From: "zendo" <linzway@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trzsz-go: init at 1.1.5
Date: Mon, 31 Jul 2023 13:39:45 +0000
Message-ID: <246356.patch.0203b73fdc54@nixpkgs.nixlore.dev>
In-Reply-To: <246356@nixpkgs.nixlore.dev>
References: <246356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246356/commits/0203b73fdc542f3c9d117f65ed37cb95a3842dfb
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/trzsz-go/default.nix | 37 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/tools/networking/trzsz-go/default.nix

diff --git a/pkgs/tools/networking/trzsz-go/default.nix b/pkgs/tools/networking/trzsz-go/default.nix
new file mode 100644
index 000000000000..b79d298e1fad
--- /dev/null
+++ b/pkgs/tools/networking/trzsz-go/default.nix
@@ -0,0 +1,37 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, makeWrapper
+, gnome
+}:
+
+buildGoModule rec {
+  pname = "trzsz-go";
+  version = "1.1.5";
+
+  src = fetchFromGitHub {
+    owner = "trzsz";
+    repo = "trzsz-go";
+    rev = "v${version}";
+    hash = "sha256-Uivb8tGiQ+5RUrx1pVefZSl8EKybGLqZR+DhZp+8B7M=";
+  };
+
+  vendorHash = "sha256-kZu0q/E3NWcYGRBQNoScBm3dXLcmVNtgrZFrhvA2wps=";
+
+  ldflags = [ "-s" "-w" ];
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  preFixup = ''
+    wrapProgram $out/bin/trzsz \
+      --prefix PATH ":" "${lib.makeBinPath [ gnome.zenity ]}";
+  '';
+
+  meta = with lib; {
+    description = "A simple SSH file transfer tools similar to lrzsz written in Go";
+    homepage = "https://github.com/trzsz/trzsz-go";
+    mainProgram = "trzsz";
+    license = licenses.mit;
+    maintainers = with maintainers; [ zendo ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 780b655cd1fa..deb533e3c4d1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35530,6 +35530,8 @@ with pkgs;
 
   trojita = libsForQt5.callPackage ../applications/networking/mailreaders/trojita { };
 
+  trzsz-go = callPackage ../tools/networking/trzsz-go { };
+
   ttyper = callPackage ../applications/misc/ttyper { };
 
   tuba = callPackage ../applications/misc/tuba { };
