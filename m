From: "William Carroll" <wpcarro@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] buildkite-cli: use patchShebangs
Date: Mon, 16 May 2022 21:38:42 +0000
Message-ID: <173311.patch.e2731683996b@nixpkgs.nixlore.dev>
In-Reply-To: <173311@nixpkgs.nixlore.dev>
References: <173311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173311/commits/e2731683996bc8bada202b36787ffce64d2d553e
X-GitHub-Login: wpcarro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While awaiting this PR: https://github.com/buildkite/cli/pull/124

TIL `patchShebangs` exists (ty @steri)
---
 .../tools/continuous-integration/buildkite-cli/default.nix    | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/tools/continuous-integration/buildkite-cli/default.nix b/pkgs/development/tools/continuous-integration/buildkite-cli/default.nix
index 0b51be5d6728..5b5978a8695c 100644
--- a/pkgs/development/tools/continuous-integration/buildkite-cli/default.nix
+++ b/pkgs/development/tools/continuous-integration/buildkite-cli/default.nix
@@ -15,6 +15,10 @@ buildGoModule rec {
 
   doCheck = false;
 
+  postPatch = ''
+    patchShebangs ".buildkite/steps/{lint,run-local}.sh"
+  '';
+
   subPackages = [ "cmd/bk" ];
 
   ldflags = [ "-s" "-w" "-X main.VERSION=${version}" ];
