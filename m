From: "Claudio Bley" <claudio.bley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] circleci-cli: Fix empty shell completion files
Date: Fri, 16 Sep 2022 23:13:50 +0000
Message-ID: <191576.patch.5c8731f759d4@nixpkgs.nixlore.dev>
In-Reply-To: <191576@nixpkgs.nixlore.dev>
References: <191576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191576/commits/5c8731f759d416ddd9eba3379b344a626c9b7581
X-GitHub-Login: eyadsibai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running `circleci` the HOME directory of the user needs to be writable
since `circleci` creates an empty `cli.yml` in `$HOME/.circleci/`.
---
 pkgs/development/tools/misc/circleci-cli/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/misc/circleci-cli/default.nix b/pkgs/development/tools/misc/circleci-cli/default.nix
index 2c83d2305563..81ad37d93914 100644
--- a/pkgs/development/tools/misc/circleci-cli/default.nix
+++ b/pkgs/development/tools/misc/circleci-cli/default.nix
@@ -23,8 +23,8 @@ buildGoModule rec {
     mv $out/bin/circleci-cli $out/bin/circleci
 
     installShellCompletion --cmd circleci \
-      --bash <($out/bin/circleci completion bash --skip-update-check) \
-      --zsh <($out/bin/circleci completion zsh --skip-update-check)
+      --bash <(HOME=$TMPDIR $out/bin/circleci completion bash --skip-update-check) \
+      --zsh <(HOME=$TMPDIR $out/bin/circleci completion zsh --skip-update-check)
   '';
 
   meta = with lib; {
