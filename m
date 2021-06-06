From: "Mark Vainomaa" <mikroskeem@mikroskeem.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] docker: narrow patchShebangs
Date: Sun, 06 Jun 2021 11:46:48 +0000
Message-ID: <125946.patch.fc38adafeaae@nixpkgs.nixlore.dev>
In-Reply-To: <125946@nixpkgs.nixlore.dev>
References: <125946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125946/commits/fc38adafeaae8c83997b8dcf7671da3db8bb277f
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/docker/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
index 27ad496b03c8..51a776b79a2d 100644
--- a/pkgs/applications/virtualization/docker/default.nix
+++ b/pkgs/applications/virtualization/docker/default.nix
@@ -78,7 +78,7 @@ rec {
       extraPath = optionals (stdenv.isLinux) (makeBinPath [ iproute2 iptables e2fsprogs xz xfsprogs procps util-linux git ]);
 
       postPatch = ''
-        patchShebangs .
+        patchShebangs hack/make.sh hack/make/
       '';
 
       buildPhase = ''
@@ -144,7 +144,7 @@ rec {
     ] ++ optionals (buildxSupport) [ docker-buildx ];
 
     postPatch = ''
-      patchShebangs .
+      patchShebangs man scripts/build/
       substituteInPlace ./scripts/build/.variables --replace "set -eu" ""
     '' + optionalString buildxSupport ''
       substituteInPlace ./cli-plugins/manager/manager_unix.go --replace /usr/libexec/docker/cli-plugins \
