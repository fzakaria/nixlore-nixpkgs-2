From: "Charles Duffy" <charles@dyfis.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnuradio: Add pyzmq as dependency to gr-zeromq
Date: Fri, 04 Feb 2022 00:55:31 +0000
Message-ID: <158070.patch.e985254986d4@nixpkgs.nixlore.dev>
In-Reply-To: <158070@nixpkgs.nixlore.dev>
References: <158070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158070/commits/e985254986d4b808671991f860d553c05d75575f
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/gnuradio/3.8.nix     | 3 ++-
 pkgs/applications/radio/gnuradio/3.9.nix     | 3 ++-
 pkgs/applications/radio/gnuradio/default.nix | 3 ++-
 3 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/radio/gnuradio/3.8.nix b/pkgs/applications/radio/gnuradio/3.8.nix
index 63adbf04b0e4..30dcb303f778 100644
--- a/pkgs/applications/radio/gnuradio/3.8.nix
+++ b/pkgs/applications/radio/gnuradio/3.8.nix
@@ -203,8 +203,9 @@ let
       runtime = [ gsl ];
     };
     gr-zeromq = {
-      runtime = [ cppzmq zeromq ];
       cmakeEnableFlag = "GR_ZEROMQ";
+      pythonRuntime = with python.pkgs; [ pyzmq ];
+      runtime = [ cppzmq zeromq ];
     };
   };
   shared = (import ./shared.nix {
diff --git a/pkgs/applications/radio/gnuradio/3.9.nix b/pkgs/applications/radio/gnuradio/3.9.nix
index 784ab7bd0fc2..63a74f9535d7 100644
--- a/pkgs/applications/radio/gnuradio/3.9.nix
+++ b/pkgs/applications/radio/gnuradio/3.9.nix
@@ -222,8 +222,9 @@ let
       runtime = [ gsl libsodium ];
     };
     gr-zeromq = {
-      runtime = [ cppzmq zeromq ];
       cmakeEnableFlag = "GR_ZEROMQ";
+      pythonRuntime = with python.pkgs; [ pyzmq ];
+      runtime = [ cppzmq zeromq ];
     };
     gr-network = {
       cmakeEnableFlag = "GR_NETWORK";
diff --git a/pkgs/applications/radio/gnuradio/default.nix b/pkgs/applications/radio/gnuradio/default.nix
index 2865e8b70a10..585307cad88e 100644
--- a/pkgs/applications/radio/gnuradio/default.nix
+++ b/pkgs/applications/radio/gnuradio/default.nix
@@ -240,8 +240,9 @@ let
       runtime = [ gsl libsodium ];
     };
     gr-zeromq = {
-      runtime = [ cppzmq zeromq ];
       cmakeEnableFlag = "GR_ZEROMQ";
+      pythonRuntime = with python.pkgs; [ pyzmq ];
+      runtime = [ cppzmq zeromq ];
     };
     gr-network = {
       cmakeEnableFlag = "GR_NETWORK";
