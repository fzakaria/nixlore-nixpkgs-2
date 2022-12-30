From: "Federico Beffa" <beffa@fbengineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/18] julia2nix.jl: Add pkg_slug function
Date: Fri, 30 Dec 2022 17:02:04 +0000
Message-ID: <208379.patch.98dc8455e575@nixpkgs.nixlore.dev>
In-Reply-To: <208379@nixpkgs.nixlore.dev>
References: <208379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208379/commits/98dc8455e5751d99f9ebeafd48878a6596b41d42
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/julia-modules/julia2nix.jl | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/julia-modules/julia2nix.jl b/pkgs/development/julia-modules/julia2nix.jl
index cc6466509e95..63af4ff3d7e8 100644
--- a/pkgs/development/julia-modules/julia2nix.jl
+++ b/pkgs/development/julia-modules/julia2nix.jl
@@ -40,11 +40,15 @@ function deps_str(deps)
     end
 end
 
+function pkg_slug(uuid, tree_hash)
+    return Base.version_slug(uuid, Base.SHA1((tree_hash)))
+end
+
 function pkg_nix(name, version, uuid, tree_hash, deps)
     server = pkg_server()
     julia_pname = "julia-bin"
     julia_version = Base.VERSION
-    # sha256 = "$(pkg_sha256(uuid, tree_hash))";
+    path = name * "/" *  pkg_slug(uuid, tree_hash);
     nix = """
         {
             pname = "$(name)";
