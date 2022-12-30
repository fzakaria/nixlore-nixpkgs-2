From: "Federico Beffa" <beffa@fbengineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/18] julia: Add julia to passthru attributes
Date: Fri, 30 Dec 2022 17:02:10 +0000
Message-ID: <208379.patch.9d82df704ea8@nixpkgs.nixlore.dev>
In-Reply-To: <208379@nixpkgs.nixlore.dev>
References: <208379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208379/commits/9d82df704ea874f488b2c7cc0fd5a044e7493f7b
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/build-env.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/julia/build-env.nix b/pkgs/development/compilers/julia/build-env.nix
index 766021e9cdfd..99200931c7ca 100644
--- a/pkgs/development/compilers/julia/build-env.nix
+++ b/pkgs/development/compilers/julia/build-env.nix
@@ -18,5 +18,7 @@ buildEnv {
         --set JULIA_LOAD_PATH "$JULIA_LOAD_PATH:$out/share/julia/packages" \
         --set JULIA_DEPOT_PATH "$JULIA_DEPOT_PATH:$out/share/julia"
     '';
+
+    passthru = { inherit julia; };
 }
 
