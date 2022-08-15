From: "pennae" <github@quasiparticle.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] nixos/*: normalize links with #TEXT=href
Date: Mon, 15 Aug 2022 05:52:04 +0000
Message-ID: <186754.patch.94ec248aac70@nixpkgs.nixlore.dev>
In-Reply-To: <186754@nixpkgs.nixlore.dev>
References: <186754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186754/commits/94ec248aac7077f3dcf59d87e9b843a640624eae
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the xslt pass will re-add this text, and not having href and text be
equal is required to automatically migrate these links to markdown.
---
 nixos/modules/programs/chromium.nix                        | 2 +-
 .../continuous-integration/hercules-ci-agent/common.nix    | 7 +++----
 2 files changed, 4 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/programs/chromium.nix b/nixos/modules/programs/chromium.nix
index 98eb071e6144..5e2e0b5741b6 100644
--- a/nixos/modules/programs/chromium.nix
+++ b/nixos/modules/programs/chromium.nix
@@ -79,7 +79,7 @@ in
         description = ''
           Extra chromium policy options. A list of available policies
           can be found in the Chrome Enterprise documentation:
-          <link xlink:href="https://cloud.google.com/docs/chrome-enterprise/policies/">https://cloud.google.com/docs/chrome-enterprise/policies/</link>
+          <link xlink:href="https://cloud.google.com/docs/chrome-enterprise/policies/"/>
           Make sure the selected policy is supported on Linux and your browser version.
         '';
         default = {};
diff --git a/nixos/modules/services/continuous-integration/hercules-ci-agent/common.nix b/nixos/modules/services/continuous-integration/hercules-ci-agent/common.nix
index 9e1fb0307576..7437242043ea 100644
--- a/nixos/modules/services/continuous-integration/hercules-ci-agent/common.nix
+++ b/nixos/modules/services/continuous-integration/hercules-ci-agent/common.nix
@@ -107,7 +107,7 @@ let
           Location of the cluster-join-token.key file.
 
           You can retrieve the contents of the file when creating a new agent via
-          <link xlink:href="https://hercules-ci.com/dashboard">https://hercules-ci.com/dashboard</link>.
+          <link xlink:href="https://hercules-ci.com/dashboard"/>.
 
           As this value is confidential, it should not be in the store, but
           installed using other means, such as agenix, NixOps
@@ -127,7 +127,7 @@ let
           copied over using other means, such as agenix, NixOps
           <literal>deployment.keys</literal>, or manual installation.
 
-          The format is described on <link xlink:href="https://docs.hercules-ci.com/hercules-ci-agent/binary-caches-json/">https://docs.hercules-ci.com/hercules-ci-agent/binary-caches-json/</link>.
+          The format is described on <link xlink:href="https://docs.hercules-ci.com/hercules-ci-agent/binary-caches-json/"/>.
         '';
         type = types.path;
         default = config.staticSecretsDirectory + "/binary-caches.json";
@@ -141,8 +141,7 @@ let
           copied over using other means, such as agenix, NixOps
           <literal>deployment.keys</literal>, or manual installation.
 
-          The format is described on <link xlink:href="https://docs.hercules-ci.com/hercules-ci-agent/secrets-json/">https://docs.hercules-ci.com/hercules-ci-agent/secrets-json/</link>.
-
+          The format is described on <link xlink:href="https://docs.hercules-ci.com/hercules-ci-agent/secrets-json/"/>.
         '';
         type = types.path;
         default = config.staticSecretsDirectory + "/secrets.json";
