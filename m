From: "Ulrik Strid" <ulrik.strid@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Fix minimalOcamlVersion
Date: Thu, 15 Jul 2021 09:28:00 +0000
Message-ID: <130256.patch.77654cb53ae2@nixpkgs.nixlore.dev>
In-Reply-To: <130256@nixpkgs.nixlore.dev>
References: <130256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130256/commits/77654cb53ae2fa2715e108bde87f898e5394a107
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ringo/default.nix | 2 ++
 pkgs/development/ocaml-modules/ringo/lwt.nix     | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/pkgs/development/ocaml-modules/ringo/default.nix b/pkgs/development/ocaml-modules/ringo/default.nix
index db4e54dc777c..7bfd38b869da 100644
--- a/pkgs/development/ocaml-modules/ringo/default.nix
+++ b/pkgs/development/ocaml-modules/ringo/default.nix
@@ -11,6 +11,8 @@ buildDunePackage rec {
     sha256 = "1zwha0ycv3rm3qnw7nkg2m08ibx39yxnx5fan4lnn82b0pdasjag";
   };
 
+  minimalOCamlVersion = "4.05";
+
   useDune2 = true;
 
   doCheck = true;
diff --git a/pkgs/development/ocaml-modules/ringo/lwt.nix b/pkgs/development/ocaml-modules/ringo/lwt.nix
index e1113f077250..be9f5bbf2b22 100644
--- a/pkgs/development/ocaml-modules/ringo/lwt.nix
+++ b/pkgs/development/ocaml-modules/ringo/lwt.nix
@@ -4,6 +4,8 @@ buildDunePackage {
   pname = "ringo-lwt";
   inherit (ringo) version src doCheck useDune2;
 
+  minimalOCamlVersion = "4.08";
+
   propagatedBuildInputs = [
     ringo
     lwt
