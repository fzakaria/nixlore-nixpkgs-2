From: "Jason A. Donenfeld" <Jason@zx2c4.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "wireguard-tools: allow system resolvconf implementation if available"
Date: Tue, 23 Nov 2021 00:36:39 +0000
Message-ID: <147071.patch.9cace9a35fb8@nixpkgs.nixlore.dev>
In-Reply-To: <147071@nixpkgs.nixlore.dev>
References: <147071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147071/commits/9cace9a35fb83998ee19b3ec9579417c1d604860
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7727ce7c3bcea49ee389966f659aa3b96394b649)
---
 pkgs/tools/networking/wireguard-tools/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/tools/networking/wireguard-tools/default.nix b/pkgs/tools/networking/wireguard-tools/default.nix
index c57b1eb56969..5df98954ae16 100644
--- a/pkgs/tools/networking/wireguard-tools/default.nix
+++ b/pkgs/tools/networking/wireguard-tools/default.nix
@@ -37,11 +37,8 @@ stdenv.mkDerivation rec {
     substituteInPlace $out/lib/systemd/system/wg-quick@.service \
       --replace /usr/bin $out/bin
   '' + lib.optionalString stdenv.isLinux ''
-    # we want to allow users to provide their own resolvconf implementation, i.e. the one provided by systemd-resolved
     for f in $out/bin/*; do
-      wrapProgram $f \
-       --prefix PATH : ${lib.makeBinPath [ procps iproute2 iptables ]} \
-       --suffix PATH : ${lib.makeBinPath [ openresolv ]}
+      wrapProgram $f --prefix PATH : ${lib.makeBinPath [ procps iproute2 iptables openresolv ]}
     done
   '' + lib.optionalString stdenv.isDarwin ''
     for f in $out/bin/*; do
