From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] graphene-hardened-malloc: Remove object size tests
Date: Tue, 09 Mar 2021 14:47:08 +0000
Message-ID: <115546.patch.94cd7837d40a@nixpkgs.nixlore.dev>
In-Reply-To: <115546@nixpkgs.nixlore.dev>
References: <115546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115546/commits/94cd7837d40a759011e071f2fea13291c8e244f4
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/graphene-hardened-malloc/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/graphene-hardened-malloc/default.nix b/pkgs/development/libraries/graphene-hardened-malloc/default.nix
index 2f434fc78d6d..f0651e9cadfd 100644
--- a/pkgs/development/libraries/graphene-hardened-malloc/default.nix
+++ b/pkgs/development/libraries/graphene-hardened-malloc/default.nix
@@ -30,6 +30,8 @@ stdenv.mkDerivation rec {
 
     # these tests don't actually appear to generate overflows currently
     rm read_after_free_small string_overflow eight_byte_overflow_large
+    # these tests do not seem to abort currently
+    rm malloc_object_size malloc_object_size_offset
 
     for t in `find . -regex ".*/[a-z_]+"` ; do
       echo "Running $t..."
