From: "Michael Raskin" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] Fix CPU reference
Date: Wed, 28 Oct 2020 13:45:52 +0000
Message-ID: <101933.patch.73f27cc8c30a@nixpkgs.nixlore.dev>
In-Reply-To: <101933@nixpkgs.nixlore.dev>
References: <101933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101933/commits/73f27cc8c30af049170b8e2c52ad0fcff377868f
X-GitHub-Login: cstich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/1.5.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/julia/1.5.nix b/pkgs/development/compilers/julia/1.5.nix
index be788666fbb9..1ba546188a9b 100644
--- a/pkgs/development/compilers/julia/1.5.nix
+++ b/pkgs/development/compilers/julia/1.5.nix
@@ -77,7 +77,7 @@ stdenv.mkDerivation rec {
       }.${arch}
               or (throw "unsupported architecture: ${arch}");
       # Julia requires Pentium 4 (SSE2) or better
-      cpuTarget = { x86_64 = "x86-64"; i686 = "pentium4"; aarch64 = "aarch64"; }.${arch}
+      cpuTarget = { x86_64 = "x86-64"; i686 = "pentium4"; aarch64 = "armv8-a"; }.${arch}
                   or (throw "unsupported architecture: ${arch}");
     # Julia applies a lot of patches to its dependencies, so for now do not use the system LLVM
     # https://github.com/JuliaLang/julia/tree/master/deps/patches
