From: "^x3ro" <git@x3ro.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] oh-my-posh: Add tests
Date: Wed, 19 Jan 2022 13:43:10 +0000
Message-ID: <155639.patch.6d730e5a2cff@nixpkgs.nixlore.dev>
In-Reply-To: <155639@nixpkgs.nixlore.dev>
References: <155639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155639/commits/6d730e5a2cff8a273ee72fac1f7b2060eaca1c10
X-GitHub-Login: x3rAx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/oh-my-posh/default.nix        | 23 ++++++
 .../test/expected-prompt.agnoster.out         |  1 +
 .../oh-my-posh/test/themes/agnoster.omp.json  | 72 +++++++++++++++++++
 3 files changed, 96 insertions(+)
 create mode 100644 pkgs/tools/misc/oh-my-posh/test/expected-prompt.agnoster.out
 create mode 100644 pkgs/tools/misc/oh-my-posh/test/themes/agnoster.omp.json

diff --git a/pkgs/tools/misc/oh-my-posh/default.nix b/pkgs/tools/misc/oh-my-posh/default.nix
index da06bffabfee..ff879e49b09a 100644
--- a/pkgs/tools/misc/oh-my-posh/default.nix
+++ b/pkgs/tools/misc/oh-my-posh/default.nix
@@ -2,6 +2,8 @@
 , lib
 , fetchFromGitHub
 , buildGoModule
+, runCommand
+, oh-my-posh
 }:
 
 buildGoModule rec {
@@ -23,6 +25,27 @@ buildGoModule rec {
     "-X main.Version=${version}"
   ];
 
+  passthru.tests = {
+    test-version = runCommand "${pname}-test-version" {} ''
+      version=$(${oh-my-posh}/bin/oh-my-posh --version)
+      [ "$version" = '${version}' ]
+      touch $out
+    '';
+    # To generate the expected-prompt.out, add `echo $prompt; exit 1` after the
+    # line `prompt=$(...)`.
+    # Then execute the test and in the error message, look for the line
+    #   For full logs, run 'nix log /nix/store/<HASH>-oh-my-posh-test-parse-config.drv'
+    # Now pipe the output of this command to the `.out` file:
+    #   $ nix log /nix/store/<HASH>-oh-my-posh-test-parse-config.drv > test/expected-prompt.out
+    test-parse-config = runCommand "${pname}-test-parse-config" {} ''
+      config='${./test/themes/agnoster.omp.json}'
+      prompt=$(${oh-my-posh}/bin/oh-my-posh -shell sh --config "$config")
+      expected=$(cat '${./test/expected-prompt.agnoster.out}')
+      [ "$prompt" = "$expected" ]
+      touch $out
+    '';
+  };
+
   meta = with lib; {
     homepage = "https://ohmyposh.dev/";
     description = "Cross platform, highly customizable and extensible prompt theme engine for any shell";
diff --git a/pkgs/tools/misc/oh-my-posh/test/expected-prompt.agnoster.out b/pkgs/tools/misc/oh-my-posh/test/expected-prompt.agnoster.out
new file mode 100644
index 000000000000..1642fc2a392f
--- /dev/null
+++ b/pkgs/tools/misc/oh-my-posh/test/expected-prompt.agnoster.out
@@ -0,0 +1 @@
+[38;2;255;255;255;49m[7m[0m[48;2;255;255;255m[38;2;16;14;35m [0m[48;2;255;255;255m[38;2;16;14;35m@localhost[0m[48;2;255;255;255m[38;2;16;14;35m [0m[48;2;145;221;255m[38;2;255;255;255m[0m[48;2;145;221;255m[38;2;16;14;35m [0m[48;2;145;221;255m[38;2;16;14;35mbuild[0m[48;2;145;221;255m[38;2;16;14;35m [0m[38;2;145;221;255m[0m[0m 
diff --git a/pkgs/tools/misc/oh-my-posh/test/themes/agnoster.omp.json b/pkgs/tools/misc/oh-my-posh/test/themes/agnoster.omp.json
new file mode 100644
index 000000000000..77b718a13033
--- /dev/null
+++ b/pkgs/tools/misc/oh-my-posh/test/themes/agnoster.omp.json
@@ -0,0 +1,72 @@
+{
+  "$schema": "https://raw.githubusercontent.com/JanDeDobbeleer/oh-my-posh/main/themes/schema.json",
+  "blocks": [
+    {
+      "type": "prompt",
+      "alignment": "left",
+      "segments": [
+        {
+          "type": "root",
+          "style": "powerline",
+          "powerline_symbol": "\uE0B0",
+          "foreground": "#100e23",
+          "background": "#ffe9aa"
+        },
+        {
+          "type": "session",
+          "style": "powerline",
+          "powerline_symbol": "\uE0B0",
+          "foreground": "#100e23",
+          "background": "#ffffff",
+          "properties": {
+            "template": "{{ .UserName }}@{{ .HostName }}"
+          }
+        },
+        {
+          "type": "path",
+          "style": "powerline",
+          "powerline_symbol": "\uE0B0",
+          "foreground": "#100e23",
+          "background": "#91ddff",
+          "properties": {
+            "home_icon": "\uF7DB",
+            "folder_icon": "\uF115",
+            "folder_separator_icon": " \uE0B1 ",
+            "style": "agnoster"
+          }
+        },
+        {
+          "type": "git",
+          "style": "powerline",
+          "powerline_symbol": "\uE0B0",
+          "foreground": "#193549",
+          "background": "#95ffa4",
+          "properties": {
+            "template": "{{ .HEAD }}"
+          }
+        },
+        {
+          "type": "python",
+          "style": "powerline",
+          "powerline_symbol": "\uE0B0",
+          "foreground": "#100e23",
+          "background": "#906cff",
+          "properties": {
+            "prefix": " \uE235 "
+          }
+        },
+        {
+          "type": "exit",
+          "style": "powerline",
+          "powerline_symbol": "\uE0B0",
+          "foreground": "#ffffff",
+          "background": "#ff8080",
+          "properties": {
+            "template": "{{ .Text }}"
+          }
+        }
+      ]
+    }
+  ],
+  "final_space": true
+}
