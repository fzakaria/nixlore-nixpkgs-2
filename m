From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] nvidia-thrust: explain (host|device)System
Date: Tue, 12 Apr 2022 14:49:52 +0000
Message-ID: <168380.patch.4965af4364c6@nixpkgs.nixlore.dev>
In-Reply-To: <168380@nixpkgs.nixlore.dev>
References: <168380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168380/commits/4965af4364c6af1ccc9c981542e11d38dac082de
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/nvidia-thrust/default.nix            | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/nvidia-thrust/default.nix b/pkgs/development/libraries/nvidia-thrust/default.nix
index 1c673837c28c..545607ead2d1 100644
--- a/pkgs/development/libraries/nvidia-thrust/default.nix
+++ b/pkgs/development/libraries/nvidia-thrust/default.nix
@@ -7,12 +7,20 @@
 , cudaPackages
 , symlinkJoin
 , tbb
-  # Upstream defaults:
 , hostSystem ? "CPP"
-, deviceSystem ? if config.cudaSupport or false then "CUDA" else "CPP"
+, deviceSystem ? if config.cudaSupport or false then "CUDA" else "OMP"
 }:
 
-assert builtins.elem deviceSystem [ "CPP" "OMP" "TBB" "CUDA" ];
+# Policy for device_vector<T>
+assert builtins.elem deviceSystem [
+  "CPP" # Serial on CPU
+  "OMP" # Parallel with OpenMP
+  "TBB" # Parallel with Intel TBB
+  "CUDA" # Parallel on GPU
+];
+
+# Policy for host_vector<T>
+# Always lives on CPU, but execution can be made parallel
 assert builtins.elem hostSystem [ "CPP" "OMP" "TBB" ];
 
 let
