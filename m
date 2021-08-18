From: "Marvin Strangfeld" <marvin@strangfeld.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubernetes-helm-wrapped: fix wrapper
Date: Wed, 18 Aug 2021 11:00:08 +0000
Message-ID: <134636.patch.1dfbe6923cc0@nixpkgs.nixlore.dev>
In-Reply-To: <134636@nixpkgs.nixlore.dev>
References: <134636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134636/commits/1dfbe6923cc0b3d21bbe133d7b1ae9f1ca016b5d
X-GitHub-Login: mstrangfeld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/helm/wrapper.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/helm/wrapper.nix b/pkgs/applications/networking/cluster/helm/wrapper.nix
index b912e9abe5b3..b9322290920e 100644
--- a/pkgs/applications/networking/cluster/helm/wrapper.nix
+++ b/pkgs/applications/networking/cluster/helm/wrapper.nix
@@ -23,8 +23,7 @@ in
     # Remove the symlinks created by symlinkJoin which we need to perform
     # extra actions upon
     postBuild = ''
-      rm $out/bin/helm
-      makeWrapper "${helm}/bin/helm" "$out/bin/helm" "--argv0" "$0" \
+      wrapProgram "$out/bin/helm" \
         "--set" "HELM_PLUGINS" "${pluginsDir}" ${extraMakeWrapperArgs}
     '';
     paths = [ helm pluginsDir ];
