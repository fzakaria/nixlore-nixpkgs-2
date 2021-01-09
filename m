From: "Carlos Fernandez Sanz" <carlos@standard.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libpromhttp: 0.1.1 -> 0.1.3
Date: Sat, 09 Jan 2021 00:40:37 +0000
Message-ID: <108823.patch.335fedb11b68@nixpkgs.nixlore.dev>
In-Reply-To: <108823@nixpkgs.nixlore.dev>
References: <108823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108823/commits/335fedb11b68567fdb0dac731fdb5c2f758db6c0
X-GitHub-Login: cfsmp3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Minor update, but they merged the patches we were including manually.
They also fixed a floating point bug on histograms.
---
 .../libraries/prometheus-client-c/default.nix | 22 ++-----------------
 1 file changed, 2 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/libraries/prometheus-client-c/default.nix b/pkgs/development/libraries/prometheus-client-c/default.nix
index 57f4ef5956f6..f4cb762d5a6c 100644
--- a/pkgs/development/libraries/prometheus-client-c/default.nix
+++ b/pkgs/development/libraries/prometheus-client-c/default.nix
@@ -13,36 +13,18 @@ let
     }:
     stdenv.mkDerivation rec {
       inherit pname;
-      version = "0.1.1";
+      version = "0.1.3";
 
       src = fetchFromGitHub {
         owner = "digitalocean";
         repo = "prometheus-client-c";
         rev = "v${version}";
-        sha256 = "0g69s24xwrv5974acshrhnp6i8rpby8c6bhz15m3d8kpgjw3cm8f";
+        sha256 = "0vsvng0nvvflcgick0bpyf8pynf0rzl2yk4mrydzbdkc6646s5sf";
       };
 
       nativeBuildInputs = [ cmake ];
       inherit buildInputs;
 
-      # These patches will be in 0.1.2
-      patches = [
-        # Required so CMAKE_INSTALL_PREFIX is honored, otherwise it
-        # installs headers in /usr/include (absolute)
-        (
-          fetchpatch {
-            url = "https://github.com/digitalocean/prometheus-client-c/commit/5fcedeb506b7d47dd7bab35797f2c3f23db6fe10.patch";
-            sha256 = "10hzg8v5jcgxz224kdq0nha9vs78wz098b0ys7gig2iwgrg018fy";
-          }
-        )
-        (
-          fetchpatch {
-            url = "https://github.com/digitalocean/prometheus-client-c/commit/0c15e7e45ad0c3726593591fdd7d8f2fde845fe3.patch";
-            sha256 = "06899v1xz3lpsdxww4p3q7pv8nrymnibncdc472056znr5fidlp0";
-          }
-        )
-      ];
-
       preConfigure = ''
         cd ${subdir}
       '';
