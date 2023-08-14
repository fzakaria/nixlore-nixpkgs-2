From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/21] lib/systems: add TODO regarding execFormats
Date: Mon, 14 Aug 2023 10:14:39 +0000
Message-ID: <249090.patch.e0da48b94c49@nixpkgs.nixlore.dev>
In-Reply-To: <249090@nixpkgs.nixlore.dev>
References: <249090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249090/commits/e0da48b94c4929e9dafd1c33dbe5bfc8770613c8
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/parse.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index 044d494fdbbc..b99b6bdf1831 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -281,6 +281,9 @@ rec {
 
   types.kernel = enum (attrValues kernels);
 
+  # TODO (@amjoseph): we should eliminate execFormats or move it to
+  # abis; executable format is a property of the ABI not the kernel.
+  # This will also clear up the netbsd kludge in tripleFromSystem.
   kernels = with execFormats; with kernelFamilies; setTypes types.openKernel {
     # TODO(@Ericson2314): Don't want to mass-rebuild yet to keeping 'darwin' as
     # the normalized name for macOS.
