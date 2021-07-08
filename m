From: "Pamplemousse" <xav.maso@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meson: Add `ninja` as a `propagatedBuildInputs`
Date: Thu, 08 Jul 2021 19:10:50 +0000
Message-ID: <129679.patch.3142b017390a@nixpkgs.nixlore.dev>
In-Reply-To: <129679@nixpkgs.nixlore.dev>
References: <129679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129679/commits/3142b017390acf4b26214121e7c38c63b84a13a4
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Pamplemousse <xav.maso@gmail.com>
---
 pkgs/development/tools/build-managers/meson/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/tools/build-managers/meson/default.nix b/pkgs/development/tools/build-managers/meson/default.nix
index de82609a5486..cfdf6b0fe043 100644
--- a/pkgs/development/tools/build-managers/meson/default.nix
+++ b/pkgs/development/tools/build-managers/meson/default.nix
@@ -1,6 +1,8 @@
 { lib
 , python3
 
+, ninja
+
 , writeTextDir
 , substituteAll
 , fetchpatch
@@ -80,6 +82,8 @@ python3.pkgs.buildPythonApplication rec {
 
   nativeBuildInputs = [ installShellFiles ];
 
+  propagatedBuildInputs = [ ninja ];
+
   postInstall = ''
     installShellCompletion --zsh data/shell-completions/zsh/_meson
     installShellCompletion --bash data/shell-completions/bash/meson
