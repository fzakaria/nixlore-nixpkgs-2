From: "cidkidnix" <cidkidnix@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] android: add comment about prebuilt in stdenv
Date: Fri, 20 Jan 2023 17:16:14 +0000
Message-ID: <211799.patch.359e8c3fdf94@nixpkgs.nixlore.dev>
In-Reply-To: <211799@nixpkgs.nixlore.dev>
References: <211799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211799/commits/359e8c3fdf94a16e5ed1185790b9efef9b6bfac6
X-GitHub-Login: cidkidnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/make-derivation.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 70fbae0a2147..1c046cbf84d1 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -432,6 +432,9 @@ else let
       __propagatedImpureHostDeps = computedPropagatedImpureHostDeps ++ __propagatedImpureHostDeps;
     } // lib.optionalAttrs (stdenv.targetPlatform.useAndroidPrebuilt) {
       # NOTE(@cidkidnix):
+      # This might work on "non-prebuilt" android, though this is only tested with
+      # prebuilt at the moment
+
       # muldefs isn't a hardening flag, so we set it here on android since
       # bionic still needs it
       LD_FLAGS = "-z,muldefs $LD_FLAGS";
