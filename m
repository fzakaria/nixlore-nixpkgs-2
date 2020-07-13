From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] bazel: add fish completions
Date: Mon, 13 Jul 2020 12:57:14 +0000
Message-ID: <93062.patch.0148565a7605@nixpkgs.nixlore.dev>
In-Reply-To: <93062@nixpkgs.nixlore.dev>
References: <93062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93062/commits/0148565a7605098570c5b1b2474696abe19cdf45
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bazel 3.3 adds a first version of completions for fish shell.

Tested manually whether fish is able to load the completions.
---
 .../development/tools/build-managers/bazel/bazel_3/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/tools/build-managers/bazel/bazel_3/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_3/default.nix
index a9701b605d5d..8d307b61351b 100644
--- a/pkgs/development/tools/build-managers/bazel/bazel_3/default.nix
+++ b/pkgs/development/tools/build-managers/bazel/bazel_3/default.nix
@@ -513,6 +513,9 @@ stdenv.mkDerivation rec {
     install -Dm644 \
       ./bazel_src/scripts/zsh_completion/_bazel \
       $out/share/zsh/site-functions/_bazel
+    install -Dm644 \
+      ./bazel_src/scripts/fish/completions/bazel.fish \
+      $out/share/fish/vendor_completions.d/bazel.fish
   '';
 
   doInstallCheck = true;
