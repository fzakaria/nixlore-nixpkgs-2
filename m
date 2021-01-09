From: "Phillip Cloud" <cloud@standard.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/22] nvidia-container-runtime: format
Date: Sat, 09 Jan 2021 15:05:17 +0000
Message-ID: <108862.patch.bc43141b48a9@nixpkgs.nixlore.dev>
In-Reply-To: <108862@nixpkgs.nixlore.dev>
References: <108862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108862/commits/bc43141b48a9b1fa9ade937a6d557c94ed24c244
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/nvidia-container-runtime/default.nix       | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/virtualization/nvidia-container-runtime/default.nix b/pkgs/applications/virtualization/nvidia-container-runtime/default.nix
index 66d133db63a5..9fe1920789a0 100644
--- a/pkgs/applications/virtualization/nvidia-container-runtime/default.nix
+++ b/pkgs/applications/virtualization/nvidia-container-runtime/default.nix
@@ -26,15 +26,18 @@ in
 buildGoPackage rec {
   pname = "nvidia-container-runtime";
   version = "3.4.0";
+
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = pname;
     rev = "v${version}";
     sha256 = "095mks0r4079vawi50pk4zb5jk0g6s9idg2s1w55a0d27jkknldr";
   };
+
   goPackagePath = "github.com/${pname}/src";
   buildFlagsArray = [ "-ldflags=" "-s -w" ];
   nativeBuildInputs = [ makeWrapper ];
+
   postInstall = ''
     mv $out/bin/{src,nvidia-container-runtime}
     mkdir -p $out/etc/nvidia-container-runtime
@@ -58,6 +61,7 @@ buildGoPackage rec {
     substituteInPlace $out/etc/nvidia-container-runtime/config.toml \
       --subst-var-by glibcbin ${lib.getBin glibc}
   '';
+
   meta = with lib; {
     homepage = "https://github.com/NVIDIA/nvidia-container-runtime";
     description = "NVIDIA container runtime";
