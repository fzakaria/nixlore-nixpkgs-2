From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ovh-ttyrec: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 19:53:47 +0000
Message-ID: <601505.patch.e83bf12f4b7e@nixpkgs.nixlore.dev>
In-Reply-To: <601505@nixpkgs.nixlore.dev>
References: <601505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601505/commits/e83bf12f4b7ed846df9aaa5af22103407861ef7d
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ov/ovh-ttyrec/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ov/ovh-ttyrec/package.nix b/pkgs/by-name/ov/ovh-ttyrec/package.nix
index 97163d70448d..4091bcb8c7aa 100644
--- a/pkgs/by-name/ov/ovh-ttyrec/package.nix
+++ b/pkgs/by-name/ov/ovh-ttyrec/package.nix
@@ -16,7 +16,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-FBBkUbyHuzvkw0aD/Fy50n/RoIarru7mS3eU8TWk/Q0=";
   };
 
-  nativeBuildInputs = [ zstd ];
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  buildInputs = [ zstd ];
 
   installPhase = ''
     mkdir -p $out/{bin,man}
