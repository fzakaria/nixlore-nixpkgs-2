From: "Federico Beffa" <beffa@fbengineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/18] julia2nix.jl: include lazy artifacts
Date: Fri, 30 Dec 2022 17:02:09 +0000
Message-ID: <208379.patch.d6e4c7b63adf@nixpkgs.nixlore.dev>
In-Reply-To: <208379@nixpkgs.nixlore.dev>
References: <208379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208379/commits/d6e4c7b63adfcd4e4ef9be9b3fe2b52a7aa796b4
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/julia-modules/julia2nix.jl | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/julia-modules/julia2nix.jl b/pkgs/development/julia-modules/julia2nix.jl
index 2016b9fd2858..1ee0b6f0c0ef 100644
--- a/pkgs/development/julia-modules/julia2nix.jl
+++ b/pkgs/development/julia-modules/julia2nix.jl
@@ -77,7 +77,7 @@ end
 
 function  artifacts_nix(pkg)
     artifacts_toml = joinpath(pkg.source, "Artifacts.toml")
-    artifacts = select_downloadable_artifacts(artifacts_toml)
+    artifacts = select_downloadable_artifacts(artifacts_toml, include_lazy=true)
     server = pkg_server()
     julia_pname = "julia-bin"
     julia_version = Base.VERSION
