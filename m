From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libavif: add thumbnailer
Date: Fri, 30 Oct 2020 21:41:52 +0000
Message-ID: <102189.patch.74dedc3d9634@nixpkgs.nixlore.dev>
In-Reply-To: <102189@nixpkgs.nixlore.dev>
References: <102189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102189/commits/74dedc3d9634b0ded41f85a8d0e697b7f2c31708
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libavif/default.nix | 5 +++++
 pkgs/development/libraries/libavif/thumbnailer | 5 +++++
 2 files changed, 10 insertions(+)
 create mode 100644 pkgs/development/libraries/libavif/thumbnailer

diff --git a/pkgs/development/libraries/libavif/default.nix b/pkgs/development/libraries/libavif/default.nix
index 37cd6d6d8118..46153ce516c9 100644
--- a/pkgs/development/libraries/libavif/default.nix
+++ b/pkgs/development/libraries/libavif/default.nix
@@ -47,6 +47,11 @@ stdenv.mkDerivation rec {
     dav1d
   ];
 
+  postInstall = ''
+    mkdir -p $out/share/thumbnailers
+    cat ${./thumbnailer} | sed "s|@bindir@|${gdk-pixbuf}/bin|g" > $out/share/thumbnailers/libavif.thumbnailer
+  '';
+
   meta = with stdenv.lib; {
     description  = "C implementation of the AV1 Image File Format";
     longDescription = ''
diff --git a/pkgs/development/libraries/libavif/thumbnailer b/pkgs/development/libraries/libavif/thumbnailer
new file mode 100644
index 000000000000..195fb01ab36e
--- /dev/null
+++ b/pkgs/development/libraries/libavif/thumbnailer
@@ -0,0 +1,5 @@
+[Thumbnailer Entry]
+TryExec=@bindir@/gdk-pixbuf-thumbnailer
+Exec=@bindir@/gdk-pixbuf-thumbnailer -s %s %u %o
+MimeType=image/avif;image/avif-sequence;
+
