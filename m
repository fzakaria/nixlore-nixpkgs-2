From: "tami5" <kkharji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] feat: pre-build vtools
Date: Tue, 22 Feb 2022 08:38:05 +0000
Message-ID: <161333.patch.a884a4936d19@nixpkgs.nixlore.dev>
In-Reply-To: <161333@nixpkgs.nixlore.dev>
References: <161333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161333/commits/a884a4936d1935d02edf47546b241ef61b589fcf
X-GitHub-Login: kkharji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/vlang/default.nix | 31 ++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/pkgs/development/compilers/vlang/default.nix b/pkgs/development/compilers/vlang/default.nix
index 3a23b325f965..70f671578e70 100644
--- a/pkgs/development/compilers/vlang/default.nix
+++ b/pkgs/development/compilers/vlang/default.nix
@@ -18,6 +18,15 @@ stdenv.mkDerivation rec {
     sha256 = "SXf4F0c4aNSL+6Dze6W8cFSqJZr361gDNAjxPjduuHw=";
   };
 
+  # Require for pre-building v tools
+  markdown_module = fetchFromGitHub {
+    name = "vmarkdown_module";
+    owner = "vlang";
+    repo = "markdown";
+    rev = "8d90d75bf1985fd73a101cba653adf04b14e1825";
+    sha256 = "SsK82AAr2qvGsK13GfCi4qvTAvUSKR7N0pLnNAH/OWU=";
+  };
+
   propagatedBuildInputs = [ glfw freetype openssl ]
     ++ lib.optional stdenv.hostPlatform.isUnix upx;
 
@@ -39,6 +48,28 @@ stdenv.mkDerivation rec {
     mv v $out/lib
     ln -s $out/lib/v $out/bin/v
     wrapProgram $out/bin/v --prefix PATH : ${lib.makeBinPath [ stdenv.cc ]}
+
+    # This is require to because after installation, v will have no write
+    # access and v tools requires installation.
+    # should have done with `$out/lib/v build-tools` but this too requires git.
+    export HOME=$out
+    # Require for vdoc
+    mkdir -p $out/.vmodules; cp -r ${markdown_module}/ $out/.vmodules/markdown
+
+    ARG="-v"
+    $out/lib/v $ARG $out/lib/cmd/tools/vfmt.v
+    $out/lib/v $ARG $out/lib/cmd/tools/vpm.v
+    $out/lib/v $ARG $out/lib/cmd/tools/vcreate.v
+    $out/lib/v $ARG $out/lib/cmd/tools/vtest.v
+    $out/lib/v $ARG $out/lib/cmd/tools/vrepl.v
+    $out/lib/v $ARG $out/lib/cmd/tools/missdoc.v
+    $out/lib/v $ARG $out/lib/cmd/tools/vbin2v.v
+    $out/lib/v $ARG $out/lib/cmd/tools/vbug.v
+    $out/lib/v $ARG $out/lib/cmd/tools/vcomplete.v
+    $out/lib/v $ARG $out/lib/cmd/tools/vwipe-cache.v
+    $out/lib/v $ARG $out/lib/cmd/tools/vdoc
+    $out/lib/v $ARG $out/lib/cmd/tools/vvet
+    $out/lib/v $ARG $out/lib/cmd/tools/vast
     runHook postInstall
   '';
 
