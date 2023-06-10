From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guayadeque: init at 0.4.7
Date: Sat, 10 Jun 2023 09:44:50 +0000
Message-ID: <237007.patch.637b47de4c0d@nixpkgs.nixlore.dev>
In-Reply-To: <237007@nixpkgs.nixlore.dev>
References: <237007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237007/commits/637b47de4c0d3483562e35d3429c460a4f2ef388
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guayadeque/package.nix | 69 ++++++++++++++++++++++++++
 1 file changed, 69 insertions(+)
 create mode 100644 pkgs/by-name/gu/guayadeque/package.nix

diff --git a/pkgs/by-name/gu/guayadeque/package.nix b/pkgs/by-name/gu/guayadeque/package.nix
new file mode 100644
index 000000000000..176b0a0a4e16
--- /dev/null
+++ b/pkgs/by-name/gu/guayadeque/package.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  wrapGAppsHook3,
+  libgpod,
+  wxGTK32,
+  sqlite,
+  curl,
+  taglib,
+  wxsqlite3,
+  jsoncpp,
+  icu,
+  gst_all_1,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "guayadeque";
+  version = "0.6.0";
+
+  src = fetchFromGitHub {
+    owner = "thothix";
+    repo = "guayadeque";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-nF1fBJlZp2RpapIcs+tmPQNHobYqIU8Ps5H/01zAyV0=";
+  };
+
+  # cmake tries to create a directory with the same name
+  postPatch = ''
+    rm build
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    libgpod
+    wxGTK32
+    sqlite
+    curl
+    taglib
+    wxsqlite3
+    jsoncpp
+    icu
+    gst_all_1.gstreamer
+    gst_all_1.gstreamermm
+  ];
+
+  cmakeFlags = [ "-DCMAKE_CXX_STANDARD=11" ];
+
+  meta = {
+    description = "Full Featured Linux media player that can easily manage large collections";
+    longDescription = ''
+      Guayadeque is a music management program designed for
+      all music enthusiasts. It is Full Featured Linux media
+      player that can easily manage large collections and
+      uses the Gstreamer media framework.
+    '';
+    homepage = "https://www.guayadeque.org";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ aleksana ];
+    platforms = lib.platforms.unix;
+  };
+})
