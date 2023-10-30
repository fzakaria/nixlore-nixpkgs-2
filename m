From: "AleXoundOS" <AleXoundOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] castopod: 1.6.4 -> 1.6.5, some fixes
Date: Mon, 30 Oct 2023 15:10:07 +0000
Message-ID: <260518.c1785428857@nixpkgs.nixlore.dev>
In-Reply-To: <260518@nixpkgs.nixlore.dev>
References: <260518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260518#issuecomment-1785428857
X-GitHub-Login: AleXoundOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt, hi! Do you know how to fix selenium for running the NixOS test?

I can override selenium in the test (effectively reverting your changes):
```diff
diff --git a/nixos/tests/castopod.nix b/nixos/tests/castopod.nix
index 9137c5df06b4..ddd8ca55a8fc 100644
--- a/nixos/tests/castopod.nix
+++ b/nixos/tests/castopod.nix
@@ -83,9 +83,19 @@ import ./make-test-python.nix ({ pkgs, lib, ... }:
           password = "Abcd1234";
           podcastTitle = "Some Title";
           episodeTitle = "Episode Title";
+          selenium = pkgs.python3Packages.selenium.overrideAttrs (_: rec {
+            version = "4.8.0";
+            src = pkgs.fetchFromGitHub {
+              owner = "SeleniumHQ";
+              repo = "selenium";
+              # check if there is a newer tag with or without -python suffix
+              rev = "refs/tags/selenium-${version}";
+              hash = "sha256-YTi6SNtTWuEPlQ3PTeis9osvtnWmZ7SRQbne9fefdco=";
+            };
+          });
           browser-test = pkgs.writers.writePython3Bin "browser-test"
             {
-              libraries = [ pkgs.python3Packages.selenium ];
+              libraries = [ selenium ];
               flakeIgnore = [ "E124" "E501" ];
             } ''
             from selenium.webdriver.common.by import By
```
It works. But is it the right approach in this case?
