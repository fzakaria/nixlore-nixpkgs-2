From: "bezmuth" <benkel97@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/68] tezos-base58: init at 1.0.0
Date: Mon, 01 Aug 2022 01:26:03 +0000
Message-ID: <184394.patch.8d03fb362fa4@nixpkgs.nixlore.dev>
In-Reply-To: <184394@nixpkgs.nixlore.dev>
References: <184394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184394/commits/8d03fb362fa44007cfdb823ede7a1838ba2203ed
X-GitHub-Login: bezmuth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 ++++
 .../ocaml-modules/tezos-base58/default.nix    | 30 +++++++++++++++++++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/tezos-base58/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index acc04a533f60..e7e4640f2c05 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14720,4 +14720,10 @@
     github = "dfithian";
     githubId = 8409320;
   };
+  bezmuth = {
+    email = "benkel97@protonmail.com";
+    name = "Ben Kelly";
+    github = "bezmuth";
+    githubId = 31394095;
+  };
 }
diff --git a/pkgs/development/ocaml-modules/tezos-base58/default.nix b/pkgs/development/ocaml-modules/tezos-base58/default.nix
new file mode 100644
index 000000000000..72b81847fc00
--- /dev/null
+++ b/pkgs/development/ocaml-modules/tezos-base58/default.nix
@@ -0,0 +1,30 @@
+{ buildDunePackage, fetchurl, lib
+, zarith, digestif, fmt
+}:
+
+buildDunePackage rec{
+  pname = "tezos-base58";
+  version = "1.0.0";
+
+  src = fetchurl {
+    url = "https://github.com/tarides/tezos-base58/releases/download/${version}/${pname}-${version}.tbz";
+    sha256 = "14w2pff5dy6mxnz588pxaf2k8xpkd51sbsys065wr51kbv1f36da";
+  };
+
+  minimumOCamlVersion = "4.08";
+
+  useDune2 = true;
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
+
+}
