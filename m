From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jaxlib: mark broken for aarch64-darwin
Date: Tue, 25 Jan 2022 00:32:29 +0000
Message-ID: <156636.patch.2a4d7538449e@nixpkgs.nixlore.dev>
In-Reply-To: <156636@nixpkgs.nixlore.dev>
References: <156636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156636/commits/2a4d7538449e032956242ab5fce968e3983719e1
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not supported

```
cc_toolchain_suite '@local_config_cc//:toolchain' does not contain a toolchain for cpu 'darwin_arm64'
```
---
 pkgs/development/python-modules/jaxlib/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
index bfb7f494ce1a..d82bfb88becd 100644
--- a/pkgs/development/python-modules/jaxlib/default.nix
+++ b/pkgs/development/python-modules/jaxlib/default.nix
@@ -56,6 +56,7 @@ let
     description = "JAX is Autograd and XLA, brought together for high-performance machine learning research.";
     homepage = "https://github.com/google/jax";
     license = licenses.asl20;
+    badPlatforms = [ "aarch64-darwin" ];
     maintainers = with maintainers; [ ndl ];
   };
 
