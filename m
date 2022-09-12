From: "Ivar Scholten" <ivar.scholten@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fetchCargoTarball: dont require setting hash/sha256
Date: Mon, 12 Sep 2022 12:17:30 +0000
Message-ID: <190925.patch.2865538228ff@nixpkgs.nixlore.dev>
In-Reply-To: <190925@nixpkgs.nixlore.dev>
References: <190925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190925/commits/2865538228ffed8bb120e23a43173f71a0382417
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It used to be required to set one of the flags influencing the FOD
output hash before we would allow a derivation to evaluate. This means
the user would usually need to set hash/sha256 to lib.fakeHash or an
empty string, otherwise we would throw.

This is inconsistent with other FODs such as fetchFromGitHub, which
allow you to neglect setting the hash. This will print a warning when
evaluation starts, and dumps the correct hash after a mismatch is
inevitably encountered.

This allows you to create an expression that will "prefetch" your
projects dependencies with less boilerplate, saving some typing.
---
 pkgs/build-support/rust/fetch-cargo-tarball/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/fetch-cargo-tarball/default.nix b/pkgs/build-support/rust/fetch-cargo-tarball/default.nix
index 2f1f3547dbb0..e4639cdc777a 100644
--- a/pkgs/build-support/rust/fetch-cargo-tarball/default.nix
+++ b/pkgs/build-support/rust/fetch-cargo-tarball/default.nix
@@ -30,7 +30,9 @@ in
 let hash_ =
   if args ? hash then { outputHashAlgo = null; outputHash = args.hash; }
   else if args ? sha256 then { outputHashAlgo = "sha256"; outputHash = args.sha256; }
-  else throw "fetchCargoTarball requires a hash for ${name}";
+  # Prints 'warning: empty hash found, assuming <lib.fakeHash>', generates the FOD hash, and exits afterwards.
+  # This is useful because it allows you to generate the output hash without any boilerplate.
+  else { outputHashAlgo = "sha256"; outputHash = ""; };
 in stdenv.mkDerivation ({
   name = "${name}-vendor.tar.gz";
   nativeBuildInputs = [ cacert git cargo-vendor-normalise cargo ] ++ nativeBuildInputs;
