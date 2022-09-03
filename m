From: "bezmuth" <benkel97@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] tezos-base58: init at 1.0.0
Date: Sat, 03 Sep 2022 07:23:05 +0000
Message-ID: <189556.patch.ce183be6a26a@nixpkgs.nixlore.dev>
In-Reply-To: <189556@nixpkgs.nixlore.dev>
References: <189556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189556/commits/ce183be6a26a2dae01363cabca3d567d75426b1e
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 +++++
 .../ocaml-modules/tezos-base58/default.nix    | 27 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 3 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/tezos-base58/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c429c50b9853..4932f21ba9aa 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15268,6 +15268,12 @@
       fingerprint = "4384 B8E1 299F C028 1641  7B8F EC30 EFBE FA7E 84A4";
     }];
   };
+  bezmuth = {
+    email = "benkel97@protonmail.com";
+    name = "Ben Kelly";
+    github = "bezmuth";
+    githubId = 31394095;
+  };
   cafkafk = {
     email = "cafkafk@cafkafk.com";
     matrix = "@cafkafk:matrix.cafkafk.com";
diff --git a/pkgs/development/ocaml-modules/tezos-base58/default.nix b/pkgs/development/ocaml-modules/tezos-base58/default.nix
new file mode 100644
index 000000000000..9a3079fc0e7f
--- /dev/null
+++ b/pkgs/development/ocaml-modules/tezos-base58/default.nix
@@ -0,0 +1,27 @@
+{ buildDunePackage, fetchurl, lib
+, zarith, digestif, fmt
+}:
+
+buildDunePackage rec {
+  pname = "tezos-base58";
+  version = "1.0.0";
+
+  src = fetchurl {
+    url = "https://github.com/tarides/tezos-base58/releases/download/${version}/${pname}-${version}.tbz";
+    sha256 = "14w2pff5dy6mxnz588pxaf2k8xpkd51sbsys065wr51kbv1f36da";
+  };
+
+  minimalOCamlVersion = "4.08";
+
+  propagatedBuildInputs = [
+    zarith digestif fmt
+  ];
+
+  meta = with lib; {
+    description = "Base58 encoding for Tezos";
+    homepage = "https://github.com/tarides/tezos-base58/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ bezmuth ];
+  };
+
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 04dfa7365dc8..19bef0b7c05b 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1421,6 +1421,8 @@ let
 
     terminal_size = callPackage ../development/ocaml-modules/terminal_size { };
 
+    tezos-base58 = callPackage ../development/ocaml-modules/tezos-base58 { };
+
     theora = callPackage ../development/ocaml-modules/theora { };
 
     toml = callPackage ../development/ocaml-modules/toml { };
