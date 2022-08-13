From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] cargoSetupHook: set crt-static
Date: Sat, 13 Aug 2022 12:46:01 +0000
Message-ID: <186443.patch.51c62063e366@nixpkgs.nixlore.dev>
In-Reply-To: <186443@nixpkgs.nixlore.dev>
References: <186443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186443/commits/51c62063e366d14e4353c85f22adb085330b9684
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tell rust if we want our binaries linked statically or dynamically.
Otherwise the compiler will always produce statically linked binaries for musl
targets, as this is the default.
---
 pkgs/build-support/rust/hooks/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/rust/hooks/default.nix b/pkgs/build-support/rust/hooks/default.nix
index 430f758e9ab8..652b074c3020 100644
--- a/pkgs/build-support/rust/hooks/default.nix
+++ b/pkgs/build-support/rust/hooks/default.nix
@@ -76,6 +76,7 @@ in {
             [target."${shortTarget}"]
             "linker" = "${ccForHost}"
           ''}
+          "rustflags" = [ "-C", "target-feature=${if stdenv.hostPlatform.isStatic then "+" else "-"}crt-static" ]
         '';
       };
     } ./cargo-setup-hook.sh) {};
