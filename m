From: "IndeedNotJames" <git@indeednotjames.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gotestwaf: fix version self-reporting
Date: Mon, 03 Apr 2023 19:23:09 +0000
Message-ID: <224518.patch.dd2afe681227@nixpkgs.nixlore.dev>
In-Reply-To: <224518@nixpkgs.nixlore.dev>
References: <224518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224518/commits/dd2afe681227be4b98f06cf603b11b310c440bef
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: Upstream uses `git describe --tags`, so we have to prefix the version string with the letter `v` just like we do in `src.rev`

See https://github.com/wallarm/gotestwaf/blob/6905eb273c44e6f5c25d04ed4ae48ec4d89e7a96/Dockerfile#L50
---
 pkgs/tools/security/gotestwaf/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/tools/security/gotestwaf/default.nix b/pkgs/tools/security/gotestwaf/default.nix
index 7f16e07299fa..6ff958aa53d4 100644
--- a/pkgs/tools/security/gotestwaf/default.nix
+++ b/pkgs/tools/security/gotestwaf/default.nix
@@ -1,6 +1,8 @@
 { lib
 , buildGoModule
 , fetchFromGitHub
+, gotestwaf
+, testers
 }:
 
 buildGoModule rec {
@@ -19,11 +21,21 @@ buildGoModule rec {
   # Some tests require networking as of v0.4.0
   doCheck = false;
 
+  ldflags = [
+    "-X github.com/wallarm/gotestwaf/internal/version.Version=v${version}"
+  ];
+
   postFixup = ''
     # Rename binary
     mv $out/bin/cmd $out/bin/${pname}
   '';
 
+  passthru.tests.version = testers.testVersion {
+    command = "gotestwaf --version";
+    package = gotestwaf;
+    version = "v${version}";
+  };
+
   meta = with lib; {
     description = "Tool for API and OWASP attack simulation";
     homepage = "https://github.com/wallarm/gotestwaf";
