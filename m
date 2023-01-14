From: "pennae" <github@quasiparticle.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemd: pull OOMPolicy patches for sessions
Date: Sat, 14 Jan 2023 11:56:00 +0000
Message-ID: <210687.patch.6c8657b9c207@nixpkgs.nixlore.dev>
In-Reply-To: <210687@nixpkgs.nixlore.dev>
References: <210687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210687/commits/6c8657b9c207a13ab9759c072e945f9069d71d22
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd 252 will kill an entire user session if a single process in it
is oom-killed. this is obviously not great, and upstream has fixed this
since.

fixes #210680
---
 pkgs/os-specific/linux/systemd/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 4e3f3762370d..7cc5e1b0e5b3 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -174,6 +174,18 @@ stdenv.mkDerivation {
     ./0016-pkg-config-derive-prefix-from-prefix.patch
     ./0017-inherit-systemd-environment-when-calling-generators.patch
     ./0018-core-don-t-taint-on-unmerged-usr.patch
+  ] ++ [
+    # systemd 252 propagates oom-kills to all processes of a login session.
+    # fixes are merged in 253.
+    # https://github.com/NixOS/nixpkgs/issues/210680
+    (fetchpatch {
+      url = "https://github.com/systemd/systemd/pull/25385.patch";
+      sha256 = "sha256-4GVBW8EH5BsfAi2cWKgRJvnw+gWE/L31Qphy0OzDH1Y=";
+    })
+    (fetchpatch {
+      url = "https://github.com/systemd/systemd/pull/25725.patch";
+      sha256 = "sha256-/I+XxeLQeDZl0bQ+kHuurLlpM7NGOb7y+zjR5HmaMuE=";
+    })
   ] ++ lib.optional stdenv.hostPlatform.isMusl (
     let
       oe-core = fetchzip {
