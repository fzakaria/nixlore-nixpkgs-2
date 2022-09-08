From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/vector: remove no longer required workaround for cross compiling
Date: Thu, 08 Sep 2022 16:35:59 +0000
Message-ID: <190358.patch.4770866f9376@nixpkgs.nixlore.dev>
In-Reply-To: <190358@nixpkgs.nixlore.dev>
References: <190358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190358/commits/4770866f937654609fc0abcd6a486999f3a1ed3e
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/logging/vector.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/logging/vector.nix b/nixos/modules/services/logging/vector.nix
index ab5ea887acba..1803ea85e49c 100644
--- a/nixos/modules/services/logging/vector.nix
+++ b/nixos/modules/services/logging/vector.nix
@@ -44,7 +44,7 @@ in
           conf = format.generate "vector.toml" cfg.settings;
           validateConfig = file:
           pkgs.runCommand "validate-vector-conf" {
-            nativeBuildInputs = [ pkgs.buildPackages.vector ];
+            nativeBuildInputs = [ pkgs.vector ];
           } ''
               vector validate --no-environment "${file}"
               ln -s "${file}" "$out"
