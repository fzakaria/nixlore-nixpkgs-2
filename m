From: "Gabriella Gonzalez" <gabriella@mercury.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Include additional fix to `ld`
Date: Tue, 31 Jan 2023 19:10:20 +0000
Message-ID: <213831.patch.1d9ab5017719@nixpkgs.nixlore.dev>
In-Reply-To: <213831@nixpkgs.nixlore.dev>
References: <213831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213831/commits/1d9ab501771962cce3d466f1cd659180049e0469
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this fix `ld` fails when response files are enabled and
the command line length exceeds 64KB.  For more details, see:

https://github.com/tpoechtrager/cctools-port/pull/132
---
 pkgs/os-specific/darwin/cctools/port.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/os-specific/darwin/cctools/port.nix b/pkgs/os-specific/darwin/cctools/port.nix
index e86ae870168e..e79bf2b1bfda 100644
--- a/pkgs/os-specific/darwin/cctools/port.nix
+++ b/pkgs/os-specific/darwin/cctools/port.nix
@@ -47,6 +47,10 @@ stdenv.mkDerivation {
       url = "https://github.com/tpoechtrager/cctools-port/commit/4a734070cd2838e49658464003de5b92271d8b9e.patch";
       hash = "sha256-72KaJyu7CHXxJJ1GNq/fz+kW1RslO3UaKI91LhBtiXA=";
     })
+    (fetchpatch {
+      url = "https://github.com/MercuryTechnologies/cctools-port/commit/e1f2802ea4bfde6fe00d2d815303392b11a262eb.patch";
+      hash = "sha256-SWVUzFaJHH2fu9y8RcU3Nx/QKx60hPE5zFx0odYDeQs=";
+    })
   ]
     ++ lib.optional stdenv.isDarwin ./darwin-no-memstream.patch;
 
