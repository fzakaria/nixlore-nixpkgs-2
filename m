From: "Jayesh Bhoot" <jayesh@bhoot.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] promise_jsoo: turn js_of_ocaml into propagatedBuildInput
Date: Mon, 09 May 2022 13:47:28 +0000
Message-ID: <172194.patch.0fe4909dc7ae@nixpkgs.nixlore.dev>
In-Reply-To: <172194@nixpkgs.nixlore.dev>
References: <172194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172194/commits/0fe4909dc7aeed753f0f1d6463f9296f431fc31d
X-GitHub-Login: bhootd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/promise_jsoo/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/promise_jsoo/default.nix b/pkgs/development/ocaml-modules/promise_jsoo/default.nix
index 4dccb3c4790c..496bd69423e2 100644
--- a/pkgs/development/ocaml-modules/promise_jsoo/default.nix
+++ b/pkgs/development/ocaml-modules/promise_jsoo/default.nix
@@ -12,12 +12,15 @@ buildDunePackage rec {
   };
 
   buildInputs = [
-    js_of_ocaml
     ppxlib
     js_of_ocaml-ppx
     gen_js_api
   ];
 
+  propagatedBuildInputs = [
+    js_of_ocaml
+  ];
+
   meta = {
     homepage = "https://github.com/mnxn/promise_jsoo";
     description = "Js_of_ocaml bindings to JS Promises with supplemental functions";
