From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] dune-release: apply yes broken pipe fix in additional places
Date: Mon, 26 Jul 2021 12:09:34 +0000
Message-ID: <131572.patch.6f460f1127f7@nixpkgs.nixlore.dev>
In-Reply-To: <131572@nixpkgs.nixlore.dev>
References: <131572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131572/commits/6f460f1127f73be60c159aa38534609e512dd74e
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems the use of yes increased and we need to fix it in additional
places. Alternatively we could ofcourse find out why SIGHUP is trapped
somewhere?!
---
 pkgs/development/tools/ocaml/dune-release/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/ocaml/dune-release/default.nix b/pkgs/development/tools/ocaml/dune-release/default.nix
index e3c8728cbfda..4e0f8d80f780 100644
--- a/pkgs/development/tools/ocaml/dune-release/default.nix
+++ b/pkgs/development/tools/ocaml/dune-release/default.nix
@@ -33,7 +33,10 @@ in buildDunePackage rec {
     sed -i '/must_exist (Cmd\.v "curl"/d' lib/github.ml
 
     # ignore weird yes error message
-    sed -i 's/yes |/yes 2>\/dev\/null |/' tests/bin/no_doc/run.t
+    sed -i 's/yes |/yes 2>\/dev\/null |/' \
+      tests/bin/no_doc/run.t \
+      tests/bin/draft/run.t \
+      tests/bin/url-file/run.t
   '';
 
   preCheck = ''
