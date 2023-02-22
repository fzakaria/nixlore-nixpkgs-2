From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 72/78] ashpd-demo: Fix build with Pipewire 0.3.64
Date: Wed, 22 Feb 2023 21:38:51 +0000
Message-ID: <217748.patch.34bff5ea5b81@nixpkgs.nixlore.dev>
In-Reply-To: <217748@nixpkgs.nixlore.dev>
References: <217748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217748/commits/34bff5ea5b817ac44c1a8b5116f4d4b1c45e860e
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/206766948
(cherry picked from commit 347504079ad48ab13359c6e8b0b4116dcc8dd2ec)
---
 pkgs/development/tools/ashpd-demo/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/tools/ashpd-demo/default.nix b/pkgs/development/tools/ashpd-demo/default.nix
index da979a62972d..9850a3e45446 100644
--- a/pkgs/development/tools/ashpd-demo/default.nix
+++ b/pkgs/development/tools/ashpd-demo/default.nix
@@ -64,6 +64,10 @@ stdenv.mkDerivation rec {
     libshumate
   ];
 
+  # FIXME: workaround for Pipewire 0.3.64 deprecated API change, remove when fixed upstream
+  # https://gitlab.freedesktop.org/pipewire/pipewire-rs/-/issues/55
+  NIX_CFLAGS_COMPILE = [ "-DPW_ENABLE_DEPRECATED" ];
+
   passthru = {
     updateScript = nix-update-script {
       attrPath = pname;
