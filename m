From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] os-prober: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 23:06:51 +0000
Message-ID: <601581.patch.c6446a17bd83@nixpkgs.nixlore.dev>
In-Reply-To: <601581@nixpkgs.nixlore.dev>
References: <601581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601581/commits/c6446a17bd839d563455a34fd940dd007175b56f
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/os-prober/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/os/os-prober/package.nix b/pkgs/by-name/os/os-prober/package.nix
index 6879a60550c0..2c06ae3af639 100644
--- a/pkgs/by-name/os/os-prober/package.nix
+++ b/pkgs/by-name/os/os-prober/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitLab,
   makeWrapper,
+  bashNonInteractive,
   nixosTests,
   # optional dependencies, the command(s) they provide
   coreutils, # mktemp
@@ -26,7 +27,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-JK1+xzbl1EyHZ4E6pmQ5NDbtivZvFySHX+JkWodxyl4=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ makeWrapper ];
+  # Shebangs of os-prober, linux-boot-prober and the probes
+  buildInputs = [ bashNonInteractive ];
   installPhase = ''
     # executables
     install -Dt $out/bin os-prober linux-boot-prober
