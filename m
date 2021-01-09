From: "Phillip Cloud" <cloud@standard.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/22] nvidia-container-toolkit: format
Date: Sat, 09 Jan 2021 15:05:18 +0000
Message-ID: <108862.patch.f91f9eacd676@nixpkgs.nixlore.dev>
In-Reply-To: <108862@nixpkgs.nixlore.dev>
References: <108862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108862/commits/f91f9eacd676ac5b54e8e2858bcbc0e3c39be9f4
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/nvidia-container-toolkit/default.nix        | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/virtualization/nvidia-container-toolkit/default.nix b/pkgs/applications/virtualization/nvidia-container-toolkit/default.nix
index cb5629935657..fd6edc64a0f6 100644
--- a/pkgs/applications/virtualization/nvidia-container-toolkit/default.nix
+++ b/pkgs/applications/virtualization/nvidia-container-toolkit/default.nix
@@ -14,15 +14,18 @@ in
 buildGoModule rec {
   pname = "nvidia-container-toolkit";
   version = "1.3.0";
+
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = pname;
     rev = "v${version}";
     sha256 = "04284bhgx4j55vg9ifvbji2bvmfjfy3h1lq7q356ffgw3yr9n0hn";
   };
+
   vendorSha256 = "17zpiyvf22skfcisflsp6pn56y6a793jcx89kw976fq2x5br1bz7";
   buildFlagsArray = [ "-ldflags=" "-s -w" ];
   nativeBuildInputs = [ makeWrapper ];
+
   postInstall = ''
     mv $out/bin/{pkg,${pname}}
     ln -s $out/bin/nvidia-container-{toolkit,runtime-hook}
