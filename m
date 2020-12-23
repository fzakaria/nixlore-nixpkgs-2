From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] hitide: init at 0.8.0
Date: Wed, 23 Dec 2020 23:52:27 +0000
Message-ID: <107505.patch.7e0f835e5659@nixpkgs.nixlore.dev>
In-Reply-To: <107505@nixpkgs.nixlore.dev>
References: <107505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107505/commits/7e0f835e56596b51342aec1a5e1cb64a476cdedc
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/servers/hitide/default.nix | 29 +++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/servers/hitide/default.nix

diff --git a/pkgs/servers/hitide/default.nix b/pkgs/servers/hitide/default.nix
new file mode 100644
index 000000000000..aea6bcfa32da
--- /dev/null
+++ b/pkgs/servers/hitide/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, fetchgit, rustPlatform
+, pkg-config
+, openssl
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "hitide";
+  version = "0.8.0";
+
+  src = fetchgit {
+    url = "https://git.sr.ht/~vpzom/hitide";
+    rev = "v${version}";
+    sha256 = "0ln41qfw3rsr37yihbjbp3qdp4gc6rhkb9kpzw2hmkaz40r9hybp";
+  };
+
+  cargoSha256 = "0nph97gq151caga45814xw77qljpccv0ac023nmafhrci1if2zmg";
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ openssl ];
+
+  meta = with stdenv.lib; {
+    description = "A frontend for lotide";
+    homepage = "https://sr.ht/~vpzom/lotide/";
+    license = licenses.agpl3Plus;
+    maintainers = with maintainers; [ matthiasbeyer ];
+    platforms = with platforms; linux;
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fb49cde2e6bb..e9d1e6dfc1f7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8934,6 +8934,8 @@ in
 
   hitch = callPackage ../servers/hitch { };
 
+  hitide = callPackage ../servers/hitide { };
+
   venus = callPackage ../tools/misc/venus {
     python = python27;
   };
