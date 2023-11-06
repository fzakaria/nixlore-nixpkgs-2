From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grc: add support for absolute store paths
Date: Mon, 06 Nov 2023 12:52:20 +0000
Message-ID: <256581.c1794750673@nixpkgs.nixlore.dev>
In-Reply-To: <256581@nixpkgs.nixlore.dev>
References: <256581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256581#issuecomment-1794750673
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible to add a patch that changes the blue color to a brighter blue?
Example:
```diff
diff --git a/pkgs/tools/misc/grc/default.nix b/pkgs/tools/misc/grc/default.nix
index 19e926c5caf6..9fde688a3108 100644
--- a/pkgs/tools/misc/grc/default.nix
+++ b/pkgs/tools/misc/grc/default.nix
@@ -25,6 +25,11 @@ buildPythonApplication rec {
     # Support for absolute store paths.
     substituteInPlace grc.conf \
       --replace "^([/\w\.]+\/)" "^([/\w\.\-]+\/)"
+
+    # Replace blue color
+    substituteInPlace colourfiles/conf.* \
+      --replace "colours=blue" "colours=bright_blue" \
+      --replace "colours=default,blue" "colours=default,bright_blue"
   '';

   nativeBuildInputs = [ installShellFiles ];
```
Reason: оn a dark background it is very difficult to read text written in blue. You have to strain your eyesight.
