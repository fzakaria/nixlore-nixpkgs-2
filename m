From: "Jim Garrison" <jim@garrison.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] ekam: use substituteInPlace, not sed
Date: Sat, 09 Oct 2021 02:44:47 +0000
Message-ID: <141064.patch.143866701593@nixpkgs.nixlore.dev>
In-Reply-To: <141064@nixpkgs.nixlore.dev>
References: <141064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141064/commits/14386670159320fee976511e74f34f49654390c2
X-GitHub-Login: garrison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Artturi <Artturin@artturin.com>
---
 pkgs/development/tools/build-managers/ekam/builder.sh | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/ekam/builder.sh b/pkgs/development/tools/build-managers/ekam/builder.sh
index 0643b8264c7a..2c975ecd9cc8 100644
--- a/pkgs/development/tools/build-managers/ekam/builder.sh
+++ b/pkgs/development/tools/build-managers/ekam/builder.sh
@@ -14,7 +14,8 @@ mkdir -p deps
 # under nix-build.
 cp -r "$capnprotoSrc" deps/capnproto
 chmod -R u+w deps/capnproto/c++/src/kj
-sed -i 's|/var/tmp|/tmp|g' deps/capnproto/c++/src/kj/filesystem-disk-test.c++
+substituteInPlace deps/capnproto/c++/src/kj/filesystem-disk-test.c++ \
+  --replace "/var/tmp" "/tmp"
 
 # NIX_ENFORCE_PURITY prevents ld from linking against anything outside
 # of the nix store -- but ekam builds capnp locally and links against it,
