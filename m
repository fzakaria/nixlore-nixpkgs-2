From: "IanHollow" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] navidromePlugins.audiomuseai: allow restricting HTTP hosts
Date: Sat, 12 Dec 2026 19:44:30 +0000
Message-ID: <601498.patch.4fcc7c4d36d0@nixpkgs.nixlore.dev>
In-Reply-To: <601498@nixpkgs.nixlore.dev>
References: <601498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601498/commits/4fcc7c4d36d0b5a51c10a431e3a06e3bf57e35ed
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6.2-sol)
---
 pkgs/by-name/na/navidrome/plugins/README.md   | 17 ++++++++++++++
 .../navidrome/plugins/audiomuseai/package.nix | 22 +++++++++++++++++++
 2 files changed, 39 insertions(+)

diff --git a/pkgs/by-name/na/navidrome/plugins/README.md b/pkgs/by-name/na/navidrome/plugins/README.md
index c418582112e2..58e6fd519511 100644
--- a/pkgs/by-name/na/navidrome/plugins/README.md
+++ b/pkgs/by-name/na/navidrome/plugins/README.md
@@ -29,3 +29,20 @@ wasi arch's `callPackage`).
 
 This builder uses the standard `buildRustPackage` under the hood (from within the
 wasi arch's `callPackage`).
+
+### AudioMuse-AI HTTP hosts
+
+The AudioMuse-AI plugin can connect to a user-configured API host. For
+deployments with a fixed endpoint, set the package's `httpHosts` argument to
+limit the hosts authorized by its manifest. For a loopback API, configure the
+plugin's API URL with the IP address and select the package as follows.
+
+```nix
+{
+  services.navidrome.withPlugins = plugins: [
+    (plugins.audiomuseai.override {
+      httpHosts = [ "127.0.0.1" ];
+    })
+  ];
+}
+```
diff --git a/pkgs/by-name/na/navidrome/plugins/audiomuseai/package.nix b/pkgs/by-name/na/navidrome/plugins/audiomuseai/package.nix
index c77ab498f08a..fc01edce3190 100644
--- a/pkgs/by-name/na/navidrome/plugins/audiomuseai/package.nix
+++ b/pkgs/by-name/na/navidrome/plugins/audiomuseai/package.nix
@@ -1,8 +1,17 @@
 {
+  buildPackages,
   lib,
   fetchFromGitHub,
   buildNavidromeGoPlugin,
+  # Set this when the deployment controls the AudioMuse API endpoint.
+  httpHosts ? null,
 }:
+assert lib.assertMsg (
+  httpHosts == null
+  || (
+    httpHosts != [ ] && lib.all (host: builtins.isString host && host != "" && host != "*") httpHosts
+  )
+) "audiomuseai: httpHosts must contain one or more explicit host patterns";
 buildNavidromeGoPlugin (finalAttrs: {
   pname = "audiomuseai";
   version = "12";
@@ -16,6 +25,19 @@ buildNavidromeGoPlugin (finalAttrs: {
 
   vendorHash = "sha256-mXes+doBSa5kcfHp1cuzTz30wnyyPN7NLC0iOSL8FDo=";
 
+  # Navidrome packages the manifest from the build tree. Keep the upstream
+  # wildcard for user-configured API endpoints by default.
+  postPatch = lib.optionalString (httpHosts != null) ''
+    ${lib.getExe buildPackages.jq} -e --argjson hosts ${lib.escapeShellArg (builtins.toJSON httpHosts)} '
+      if .permissions.http.requiredHosts == ["*"] then
+        .permissions.http.requiredHosts = $hosts
+      else
+        error("unexpected upstream HTTP permissions")
+      end
+    ' manifest.json > manifest.json.tmp
+    mv manifest.json.tmp manifest.json
+  '';
+
   meta = {
     changelog = "https://github.com/NeptuneHub/AudioMuse-AI-NV-plugin/releases/tag/v${finalAttrs.version}";
     description = "Navidrome plugin that integrates core AudioMuse-AI features into the Navidrome frontend.";
