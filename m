From: "Shubhanshu Tomar" <tomarshubhanshu@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloudflare-warp: update the source to comply with the new URL
Date: Thu, 22 Jun 2023 13:31:05 +0000
Message-ID: <239202.patch.5b69e9627953@nixpkgs.nixlore.dev>
In-Reply-To: <239202@nixpkgs.nixlore.dev>
References: <239202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239202/commits/5b69e962795398c638589e10aa58109df4406b85
X-GitHub-Login: tomshoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The source for downloading the cloudflare-warp package has been update upstream, rendering the previous URL invalid (returns 404). This commit aims to fix that and comply with the changes from [cloudflare](https://pkg.cloudflareclient.com/).
---
 pkgs/tools/networking/cloudflare-warp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/cloudflare-warp/default.nix b/pkgs/tools/networking/cloudflare-warp/default.nix
index 9073cc9897e7..1bb773c3f7ac 100644
--- a/pkgs/tools/networking/cloudflare-warp/default.nix
+++ b/pkgs/tools/networking/cloudflare-warp/default.nix
@@ -15,8 +15,8 @@ stdenv.mkDerivation rec {
   version = "2023.3.398";
 
   src = fetchurl {
-    url = "https://pkg.cloudflareclient.com/uploads/cloudflare_warp_2023_3_398_1_amd64_002e48d521.deb";
-    hash = "sha256-1var+/G3WwICRLXsMHke277tmPYRPFW8Yf9b1Ex9OmU=";
+    url = "https://pkg.cloudflareclient.com/pool/focal/main/c/cloudflare-warp/cloudflare-warp_${version}-1_amd64.deb";
+    hash = "sha256-VBNJqHF2RPBm3121abjvI/qeCnygMlF2q9YsGO97A3g=";
   };
 
   nativeBuildInputs = [
