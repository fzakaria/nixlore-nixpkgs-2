From: "Elie" <elie.charra@snyk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] driftctl: Remove dirty sed in flavor of ldflags
Date: Mon, 29 Nov 2021 16:05:50 +0000
Message-ID: <147896.patch.afe8488804c8@nixpkgs.nixlore.dev>
In-Reply-To: <147896@nixpkgs.nixlore.dev>
References: <147896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147896/commits/afe8488804c8468dd1c36c61f095487827cb021f
X-GitHub-Login: eliecharra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/driftctl/default.nix            | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/cluster/driftctl/default.nix b/pkgs/applications/networking/cluster/driftctl/default.nix
index db96fd0ea9b7..7ad9f21be421 100644
--- a/pkgs/applications/networking/cluster/driftctl/default.nix
+++ b/pkgs/applications/networking/cluster/driftctl/default.nix
@@ -23,13 +23,13 @@ buildGoModule rec {
     # and remove corresponding flags from --help, so things look tidy.
     find -name driftctl.go | \
       xargs sed -i -e '/("no-version-check"/ d'  -e '/("disable-telemetry"/ d'
-
-    # Presumably it can be done with ldflags, but I failed to find incantation
-    # that would work, we here we go old-school.
-    find -name version.go | xargs sed -i -e 's/"dev"/"${version}"/'
-    find -name build.go | xargs sed -i -e 's/"dev"/"release"/'
   '';
 
+  ldflags = [
+    "-X github.com/cloudskiff/driftctl/build.env=release"
+    "-X github.com/cloudskiff/driftctl/pkg/version.version=v${version}"
+  ];
+
   meta = with lib; {
     description = "Tool to track infrastructure drift";
     homepage = "https://github.com/cloudskiff/driftctl";
