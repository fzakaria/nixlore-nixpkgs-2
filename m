From: "Zoey de Souza Pessanha" <zoey.spessanha@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] chore: do not allow checkPhase
Date: Sat, 02 Jul 2022 17:47:13 +0000
Message-ID: <179932.patch.8e9928a1d083@nixpkgs.nixlore.dev>
In-Reply-To: <179932@nixpkgs.nixlore.dev>
References: <179932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179932/commits/8e9928a1d083a4c0a5152ff05bc54cb5c05213ce
X-GitHub-Login: zoedsoupe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/nixpacks/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/virtualization/nixpacks/default.nix b/pkgs/applications/virtualization/nixpacks/default.nix
index fa2994e88983..065c9324add5 100644
--- a/pkgs/applications/virtualization/nixpacks/default.nix
+++ b/pkgs/applications/virtualization/nixpacks/default.nix
@@ -4,6 +4,8 @@ rustPlatform.buildRustPackage rec {
   pname = "nixpacks";
   version = "v0.1.7";
   cargoSha256 = "iA8ODh1NmUBfyH6syvVD32jDeLYG2LeLTo2lQoO93lc=";
+  # skip test due FHS dependency
+  doCheck = false;
   src = fetchFromGitHub {
     owner = "railwayapp";
     repo = pname;
