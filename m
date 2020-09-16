From: "Robbert Gurdeep Singh" <git@beardhatcode.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zettlr: init at version 1.7.5
Date: Wed, 16 Sep 2020 19:29:41 +0000
Message-ID: <98123.patch.969fafa46129@nixpkgs.nixlore.dev>
In-Reply-To: <98123@nixpkgs.nixlore.dev>
References: <98123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98123/commits/969fafa4612983f28b58754feaf7f7a2338779bf
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix              |  6 ++
 pkgs/applications/editors/zettlr/default.nix | 80 ++++++++++++++++++++
 2 files changed, 86 insertions(+)
 create mode 100644 pkgs/applications/editors/zettlr/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 80a88a2cd3ff..9b9fc772e935 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -974,6 +974,12 @@
     githubId = 14111;
     name = "Brandon Dimcheff";
   };
+  beardhatcode = {
+    email = "nixos@beardhatcode.be";
+    github = "beardhatcode";
+    githubId = 662538;
+    name = "Robbert Gurdeep Singh";
+  };
   bendlas = {
     email = "herwig@bendlas.net";
     github = "bendlas";
diff --git a/pkgs/applications/editors/zettlr/default.nix b/pkgs/applications/editors/zettlr/default.nix
new file mode 100644
index 000000000000..5ae4ddb0f72c
--- /dev/null
+++ b/pkgs/applications/editors/zettlr/default.nix
@@ -0,0 +1,80 @@
+{ electron_9
+, dpkg
+, fetchurl
+, glib
+, gsettings-desktop-schemas
+, gtk3
+, lib
+, makeWrapper
+, stdenv
+, wrapGAppsHook
+, withPandoc ? true
+, pandoc
+, haskellPackages
+, withLatex ? true
+, texlive
+,...}:
+
+stdenv.mkDerivation rec {
+  pname="zettlr";
+  version="1.7.5";
+
+  src = fetchurl {
+    url="https://github.com/Zettlr/Zettlr/releases/download/v${version}/Zettlr-${version}-amd64.deb";
+    sha256="9e680742ba17fb9253350f35aec105307b7da309ce295d4f8360eaeba9e8a9bd";
+
+  };
+
+  nativeBuildInputs = [
+    dpkg
+    makeWrapper
+    wrapGAppsHook
+  ];
+
+  buildInputs = [
+    glib
+    gsettings-desktop-schemas
+    gtk3
+  ];
+
+
+  unpackPhase = "dpkg-deb --fsys-tarfile $src | tar -x --no-same-permissions --no-same-owner";
+
+  dontWrapGApps = true;
+
+  installPhase = ''
+    set -x
+    runHook preInstall
+    ls >&2;
+    mkdir -p $out/bin $out/share
+    cp opt/Zettlr/resources/app.asar $out/share/zettlr.asar
+    {
+      cd usr
+      cp -r share/{applications,icons,mime} $out/share/
+    }
+    sed -i '/^Exec=/s:.*:Exec='"$out"'/bin/zettlr %U:' $out/share/applications/zettlr.desktop
+    runHook postInstall
+    set +x
+  '';
+
+  postFixup = ''
+    makeWrapper ${electron_9}/bin/electron $out/bin/zettlr \
+      --add-flags $out/share/zettlr.asar ${
+      lib.optionalString withPandoc ''\
+        --prefix PATH : "${lib.makeBinPath [ pandoc haskellPackages.pandoc-citeproc ]}"''
+      }${
+      lib.optionalString withLatex ''\
+        --prefix PATH : "${texlive.combined.scheme-medium}/bin"''
+      }
+
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = "https://www.zettlr.com/";
+    description = "A Markdown Editor for the 21st century.";
+    platforms = platforms.unix;
+    license = licenses.gpl3;
+    maintainers = [ maintainers.beardhatcode ];
+  };
+
+}
