From: "Mark Vainomaa" <mikroskeem@mikroskeem.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] docker: narrow patchShebangs
Date: Sun, 25 Jul 2021 10:32:21 +0000
Message-ID: <131456.patch.867a90866ed6@nixpkgs.nixlore.dev>
In-Reply-To: <131456@nixpkgs.nixlore.dev>
References: <131456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131456/commits/867a90866ed6c6ccd2f74a3552d4cbaf41e6e8d2
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fc38adafeaae8c83997b8dcf7671da3db8bb277f)
---
 pkgs/applications/virtualization/docker/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
index ac8e54377338..ab1ebc9c04f4 100644
--- a/pkgs/applications/virtualization/docker/default.nix
+++ b/pkgs/applications/virtualization/docker/default.nix
@@ -76,7 +76,7 @@ rec {
       extraPath = optionals (stdenv.isLinux) (makeBinPath [ iproute2 iptables e2fsprogs xz xfsprogs procps util-linux git ]);
 
       postPatch = ''
-        patchShebangs .
+        patchShebangs hack/make.sh hack/make/
       '';
 
       buildPhase = ''
@@ -142,7 +142,7 @@ rec {
     ] ++ optionals (buildxSupport) [ docker-buildx ];
 
     postPatch = ''
-      patchShebangs .
+      patchShebangs man scripts/build/
       substituteInPlace ./scripts/build/.variables --replace "set -eu" ""
     '' + optionalString buildxSupport ''
       substituteInPlace ./cli-plugins/manager/manager_unix.go --replace /usr/libexec/docker/cli-plugins \
