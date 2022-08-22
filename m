From: "Ivan Shapovalov" <intelfx@intelfx.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] make-system-tarball: use `pixz -t`
Date: Mon, 22 Aug 2022 02:38:50 +0000
Message-ID: <187817.patch.ac18c55b5698@nixpkgs.nixlore.dev>
In-Reply-To: <187817@nixpkgs.nixlore.dev>
References: <187817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187817/commits/ac18c55b5698abac81164d66d5a7eabd1ae66c90
X-GitHub-Login: intelfx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pass `-t` to pixz to prevent it from appending an index to the end of
the uncompressed stream, confusing tools such as `machinectl import-tar`.

Fixes: #187816
---
 nixos/lib/make-system-tarball.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/lib/make-system-tarball.nix b/nixos/lib/make-system-tarball.nix
index dab168f4a481..325792f97e8f 100644
--- a/nixos/lib/make-system-tarball.nix
+++ b/nixos/lib/make-system-tarball.nix
@@ -22,7 +22,7 @@
   # Extra tar arguments
 , extraArgs ? ""
   # Command used for compression
-, compressCommand ? "pixz"
+, compressCommand ? "pixz -t"
   # Extension for the compressed tarball
 , compressionExtension ? ".xz"
   # extra inputs, like the compressor to use
