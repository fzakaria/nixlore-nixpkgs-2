From: "Michael Brantley" <limeytexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] buildRustPackage: drop name from cargoDeps inputs
Date: Thu, 11 Feb 2021 12:26:38 +0000
Message-ID: <112764.patch.92da5f209c8a@nixpkgs.nixlore.dev>
In-Reply-To: <112764@nixpkgs.nixlore.dev>
References: <112764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112764/commits/92da5f209c8a6edb83865690b6137689793e027a
X-GitHub-Login: limeytexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the requesting package's name as an input to fetchCargoTarball()
changes the resulting path of `cargoDeps` when version numbers change,
which in turn leads to a mismatched `cargoSha256` checksum.  Dropping
the name from the list of inputs ensures that differing versions of the
same package will use the same `cargoDeps`, and this is useful as it
preserves the ability to change or override the version number for a
package build without requiring a change of checksum.
---
 pkgs/build-support/rust/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
index dc86a7dc581f..e6583bf447bc 100644
--- a/pkgs/build-support/rust/default.nix
+++ b/pkgs/build-support/rust/default.nix
@@ -60,7 +60,7 @@ let
 
   cargoDeps = if cargoVendorDir == null
     then fetchCargoTarball ({
-        inherit name src srcs sourceRoot unpackPhase cargoUpdateHook;
+        inherit src srcs sourceRoot unpackPhase cargoUpdateHook;
         hash = cargoHash;
         patches = cargoPatches;
         sha256 = cargoSha256;
