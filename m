From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] radicle-upstream: workaround build failure due to missing libgcc
Date: Tue, 22 Aug 2023 08:26:53 +0000
Message-ID: <250710.patch.0383f5f2d2aa@nixpkgs.nixlore.dev>
In-Reply-To: <250710@nixpkgs.nixlore.dev>
References: <250710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250710/commits/0383f5f2d2aa0f2361aa512aa612c5aff75a4256
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change build fails as:

       > searching for dependencies of /nix/store/gv5yvdd91vg3f4s1j6zf07xkclcpqn1c-git-remote-rad-0.3.0/bin/git-remote-rad
       >     libgcc_s.so.1 -> not found!
       > auto-patchelf: 1 dependencies could not be satisfied

This happens because `autoPatchelfHook` does not pull the dependency in
automatically and requires explicitly exposing internal implementation
details of the `stdenv`.
---
 .../version-management/radicle-upstream/default.nix             | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/radicle-upstream/default.nix b/pkgs/applications/version-management/radicle-upstream/default.nix
index c88d0b9d38666..ad4a1b50d80bd 100644
--- a/pkgs/applications/version-management/radicle-upstream/default.nix
+++ b/pkgs/applications/version-management/radicle-upstream/default.nix
@@ -25,7 +25,7 @@ let
     src = contents;
 
     nativeBuildInputs = [ autoPatchelfHook ];
-    buildInputs = [ zlib ];
+    buildInputs = [ zlib stdenv.cc.cc.libgcc or null ];
 
     installPhase = ''
       mkdir -p $out/bin/
