From: "toastal" <toastal@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] JuliaMono font
Date: Mon, 12 Oct 2020 09:53:25 +0000
Message-ID: <100327.patch.3f545482c65b@nixpkgs.nixlore.dev>
In-Reply-To: <100327@nixpkgs.nixlore.dev>
References: <100327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100327/commits/3f545482c65be45066b07b876fef8739a33c6fba
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix       |  6 +++++
 pkgs/data/fonts/juliamono/default.nix | 36 +++++++++++++++++++++++++++
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/data/fonts/juliamono/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index dc92712e4503..7ee02e6f1fdc 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8677,6 +8677,12 @@
     githubId = 9853194;
     name = "Philipp Bartsch";
   };
+  toastal = {
+    email = "toastal+nix@protonmail.com";
+    github = "toastal";
+    githubId = 561087;
+    name = "toastal";
+  };
   tobim = {
     email = "nix@tobim.fastmail.fm";
     github = "tobim";
diff --git a/pkgs/data/fonts/juliamono/default.nix b/pkgs/data/fonts/juliamono/default.nix
new file mode 100644
index 000000000000..ad9a8a035013
--- /dev/null
+++ b/pkgs/data/fonts/juliamono/default.nix
@@ -0,0 +1,36 @@
+{ lib, fetchzip }:
+
+let
+  version = "0.019";
+
+in fetchzip rec {
+  name = "juliamono-${version}";
+
+  url = "https://github.com/cormullion/juliamono/releases/download/v${version}/JuliaMono.tar.gz";
+
+  postFetch = ''
+    mkdir -p $out/share/fonts/truetype
+    tar -xzvf $downloadedFile
+    install -m444 -Dt $out/share/fonts/truetype *.ttf
+  '';
+  sha256 = "1s21vjdyfbwki73sxw1bdiqs8y2s6xkra4hsgl3lz6r921z0rgh6";
+
+  meta = with lib; {
+    homepage = "https://juliamono.netlify.app/";
+    description = "monospaced font for scientific and technical computing";
+    longDescription = ''
+      JuliaMono is a monospaced typeface designed for programming in the Julia Programming Language and in other text editing environments that require a wide range of specialist and technical Unicode characters. It was intended as an experiment to be presented at the 2020 JuliaCon conference in Lisbon, Portugal (which of course didn’t happen).
+
+      JuliaMono is:
+
+      - free
+      - distributed with a liberal licence
+      - suitable for scientific and technical programming as well as for general purpose hacking
+      - easy to use, simple, friendly, and approachable
+    '';
+    license = licenses.ofl;
+    maintainers = with maintainers; [ toastal ];
+    platforms = platforms.all;
+  };
+}
+
