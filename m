From: "Victor Engmark" <vengmark@linz.govt.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] build-support: ShellCheck trivial builder output
Date: Thu, 09 Dec 2021 22:30:23 +0000
Message-ID: <149934.patch.8021ce076e00@nixpkgs.nixlore.dev>
In-Reply-To: <149934@nixpkgs.nixlore.dev>
References: <149934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149934/commits/8021ce076e001173c183901a6d9c58fb31fa6e58
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/trivial-builders.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
index 3c9f3189d2cf..c087582812d9 100644
--- a/pkgs/build-support/trivial-builders.nix
+++ b/pkgs/build-support/trivial-builders.nix
@@ -220,6 +220,7 @@ rec {
         '';
       checkPhase = ''
         ${stdenv.shell} -n $out
+        ${shellcheck}/bin/shellcheck "$out"
       '';
     };
 
@@ -247,6 +248,7 @@ rec {
         '';
       checkPhase = ''
         ${stdenv.shell} -n $out/bin/${name}
+        ${shellcheck}/bin/shellcheck "$out"
       '';
     };
 
