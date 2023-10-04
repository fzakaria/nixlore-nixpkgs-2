From: "Samuel Tardieu" <sam@rfc1149.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cmsis-pack-manager: propagate cffi properly
Date: Wed, 04 Oct 2023 17:09:18 +0000
Message-ID: <259032.patch.2d6d44078608@nixpkgs.nixlore.dev>
In-Reply-To: <259032@nixpkgs.nixlore.dev>
References: <259032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259032/commits/2d6d440786086d612d5c6f1be889a546a77357a3
X-GitHub-Login: samueltardieu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this patch, `pyocd` fails (`nix run nixpkgs#pyocd`) because
`cffi` is not propagated properly along with `cmsis-pack-manager`:

```
$ nix run nixpkgs#pyocd
Traceback (most recent call last):
[…]
pkg_resources.DistributionNotFound: The 'cffi' distribution was not found and is required by cmsis-pack-manager
```
---
 pkgs/development/python-modules/cmsis-pack-manager/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cmsis-pack-manager/default.nix b/pkgs/development/python-modules/cmsis-pack-manager/default.nix
index 6043f1c15565..9ba047a5f402 100644
--- a/pkgs/development/python-modules/cmsis-pack-manager/default.nix
+++ b/pkgs/development/python-modules/cmsis-pack-manager/default.nix
@@ -32,10 +32,9 @@ buildPythonPackage rec {
   };
 
   nativeBuildInputs = [ rustPlatform.cargoSetupHook rustPlatform.maturinBuildHook ];
-  propagatedNativeBuildInputs = [ cffi ];
   buildInputs = [ libiconv ]
     ++ lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.Security;
-  propagatedBuildInputs = [ appdirs pyyaml ];
+  propagatedBuildInputs = [ appdirs cffi pyyaml ];
   nativeCheckInputs = [ hypothesis jinja2 pytestCheckHook unzip ];
 
   # remove cmsis_pack_manager source directory so that binaries can be imported
