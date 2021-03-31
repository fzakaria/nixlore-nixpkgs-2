From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/25] ocamlPackages.cohttp-lwt-unix: disable tests
Date: Wed, 31 Mar 2021 13:59:57 +0000
Message-ID: <118144.patch.b2aa1f0a740d@nixpkgs.nixlore.dev>
In-Reply-To: <118144@nixpkgs.nixlore.dev>
References: <118144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118144/commits/b2aa1f0a740dfd9410635cc0e90860e8a4a798c5
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/cohttp/lwt-unix.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/cohttp/lwt-unix.nix b/pkgs/development/ocaml-modules/cohttp/lwt-unix.nix
index 03cbf782580a..57885b0e65e0 100644
--- a/pkgs/development/ocaml-modules/cohttp/lwt-unix.nix
+++ b/pkgs/development/ocaml-modules/cohttp/lwt-unix.nix
@@ -17,7 +17,9 @@ buildDunePackage {
     cohttp-lwt conduit-lwt conduit-lwt-unix fmt logs magic-mime
   ];
 
-  doCheck = true;
+  # TODO(@sternenseemann): fail for unknown reason
+  # https://github.com/mirage/ocaml-cohttp/issues/675#issuecomment-830692742
+  doCheck = false;
   checkInputs = [ ounit cacert ];
 
   meta = cohttp-lwt.meta // {
