From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] lotide: init at 0.8.0
Date: Wed, 23 Dec 2020 23:52:28 +0000
Message-ID: <107505.patch.adfb555092be@nixpkgs.nixlore.dev>
In-Reply-To: <107505@nixpkgs.nixlore.dev>
References: <107505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107505/commits/adfb555092bee90647d8c056dc72e7d1337789ef
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/servers/lotide/default.nix | 32 ++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/servers/lotide/default.nix

diff --git a/pkgs/servers/lotide/default.nix b/pkgs/servers/lotide/default.nix
new file mode 100644
index 000000000000..9b8c83769a2e
--- /dev/null
+++ b/pkgs/servers/lotide/default.nix
@@ -0,0 +1,32 @@
+{ stdenv, fetchgit, rustPlatform
+, pkg-config
+, openssl
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "lotide";
+  version = "0.8.0";
+
+  src = fetchgit {
+    url = "https://git.sr.ht/~vpzom/lotide";
+    rev = "v${version}";
+    sha256 = "0qhrr4zfvrizjc0chixfyf71rh0ifxrnzl6hklhbgh6xchknvrgn";
+  };
+
+  cargoSha256 = "10jpzcv83l1xsrpz9n2hqaszw40x6kkp39gm71bi2njnbcn1023q";
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ openssl ];
+
+  # requires database to be present.
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    description = "A federated forum / link aggregator using ActivityPub";
+    homepage = "https://sr.ht/~vpzom/lotide/";
+    license = licenses.agpl3Plus;
+    maintainers = with maintainers; [ matthiasbeyer ];
+    platforms = with platforms; linux;
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e9d1e6dfc1f7..a93e4ddce364 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5621,6 +5621,8 @@ in
 
   lolcat = callPackage ../tools/misc/lolcat { };
 
+  lotide = callPackage ../servers/lotide { };
+
   lottieconverter = callPackage ../tools/misc/lottieconverter { };
 
   lsd = callPackage ../tools/misc/lsd { };
