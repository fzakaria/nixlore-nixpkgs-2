From: "Leif Middelschulte" <leif.middelschulte@klsmartin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meson: cross-file: fix used linker
Date: Fri, 11 Jun 2021 07:50:19 +0000
Message-ID: <126567.patch.ac9dba58171e@nixpkgs.nixlore.dev>
In-Reply-To: <126567@nixpkgs.nixlore.dev>
References: <126567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126567/commits/ac9dba58171ef066c84baf54bb681ef406ade19c
X-GitHub-Login: leiflm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the generated cross file outside the nix-shell results in partially broken binaries.

An example "partial breakage" would be a simple call of `fprintf` (to `stderr`):
While the application will be exectuable, it raises a SEGV during the `fprintf` call.

Using `gold` as a linker fixes the issue for a unknown reason.

Signed-off-by: Leif Middelschulte <Leif.Middelschulte@klsmartin.com>
---
 pkgs/stdenv/generic/make-derivation.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 4536024c5118..02574093cad7 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -301,6 +301,14 @@ in rec {
               cpu_family = '${cpuFamily stdenv.targetPlatform}'
               cpu = '${stdenv.targetPlatform.parsed.cpu.name}'
               endian = ${if stdenv.targetPlatform.isLittleEndian then "'little'" else "'big'"}
+              
+              ${if stdenv.targetPlatform.isAarch32 then "
+              # The default linker seems to create partially broken (SEGVing) applications for ARM hosts.
+              # Use `gold` until the issue is resolved.
+              [binaries]
+              c_ld = 'gold'
+              cpp_ld = 'gold'
+              "}
             '';
           in [ "--cross-file=${crossFile}" ] ++ mesonFlags;
         } // lib.optionalAttrs (attrs.enableParallelBuilding or false) {
