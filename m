From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] matrix-synapse: fix PYTHONPATH wrapper
Date: Wed, 15 Mar 2023 12:52:18 +0000
Message-ID: <221318.patch.5bf466dae987@nixpkgs.nixlore.dev>
In-Reply-To: <221318@nixpkgs.nixlore.dev>
References: <221318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221318/commits/5bf466dae98770bc36fde98eb515bb2e58e0e1cb
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/matrix-synapse/wrapper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/matrix-synapse/wrapper.nix b/pkgs/servers/matrix-synapse/wrapper.nix
index 65f06e808a79..6be1e7af7fab 100644
--- a/pkgs/servers/matrix-synapse/wrapper.nix
+++ b/pkgs/servers/matrix-synapse/wrapper.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation {
     for bin in ${matrix-synapse-unwrapped}/bin/*; do
       echo $bin
       makeWrapper "$bin" "$out/bin/$(basename $bin)" \
-        --set PYTHONPATH=${searchPath}
+        --set PYTHONPATH ${searchPath}
     done;
   '';
 
