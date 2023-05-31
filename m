From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/33] lib/systems: add TODO regarding execFormats
Date: Wed, 31 May 2023 16:53:55 +0000
Message-ID: <235230.patch.7c77d76f6713@nixpkgs.nixlore.dev>
In-Reply-To: <235230@nixpkgs.nixlore.dev>
References: <235230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235230/commits/7c77d76f6713530a0b7bf9e34a0d1f14afd6a50c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/parse.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index d33e1362c90b..6c4e3cd8c794 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -290,6 +290,9 @@ rec {
 
   types.kernel = enum (attrValues kernels);
 
+  # TODO (@amjoseph): we should eliminate execFormats or move it to
+  # abis; executable format is a property of the ABI not the kernel.
+  # This will also clear up the netbsd kludge in tripleFromSystem.
   kernels = with execFormats; with kernelFamilies; setTypes types.openKernel {
     # TODO(@Ericson2314): Don't want to mass-rebuild yet to keeping 'darwin' as
     # the normalized name for macOS.
