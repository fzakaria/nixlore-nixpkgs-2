From: "Finn Behrens" <me@kloenk.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pleroma: digest static files at build time
Date: Fri, 31 Dec 2021 15:49:05 +0000
Message-ID: <152956.patch.99fc898a9396@nixpkgs.nixlore.dev>
In-Reply-To: <152956@nixpkgs.nixlore.dev>
References: <152956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152956/commits/99fc898a93964480ec4340eace064a2f826ae143
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/pleroma/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/servers/pleroma/default.nix b/pkgs/servers/pleroma/default.nix
index 5419ad97633b..1a5bbb742c08 100644
--- a/pkgs/servers/pleroma/default.nix
+++ b/pkgs/servers/pleroma/default.nix
@@ -199,6 +199,10 @@ beamPackages.mixRelease rec {
     });
   };
 
+  postBuild = ''
+    mix phx.digest --no-deps-check
+  '';
+
   passthru = {
     tests.pleroma = nixosTests.pleroma;
     inherit mixNixDeps;
