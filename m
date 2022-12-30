From: "Federico Beffa" <beffa@fbengineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/18] julia2nix.jl: Allow to specify package version with 'Pkg' syntax
Date: Fri, 30 Dec 2022 17:02:05 +0000
Message-ID: <208379.patch.014bcbb9db23@nixpkgs.nixlore.dev>
In-Reply-To: <208379@nixpkgs.nixlore.dev>
References: <208379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208379/commits/014bcbb9db23385d59f06f891e94aa88aec47194
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/julia-modules/julia2nix.jl | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/julia-modules/julia2nix.jl b/pkgs/development/julia-modules/julia2nix.jl
index 63af4ff3d7e8..1992d2babc76 100644
--- a/pkgs/development/julia-modules/julia2nix.jl
+++ b/pkgs/development/julia-modules/julia2nix.jl
@@ -147,7 +147,7 @@ function parse_args(args = Base.ARGS)
         print_usage()
         exit(0)
     end
-    pkgs = map(a -> PackageSpec(name = a), Base.ARGS) ::Vector{PackageSpec}
+    pkgs = map(p -> Pkg.REPLMode.parse_package(Pkg.REPLMode.lex(p), ())[1], Base.ARGS)
     return pkgs
 end
 
