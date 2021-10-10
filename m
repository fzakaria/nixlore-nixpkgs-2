From: "jdreaver" <jdreaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prowlarr: init at 0.1.1.978
Date: Sun, 10 Oct 2021 16:33:36 +0000
Message-ID: <136039.c939512395@nixpkgs.nixlore.dev>
In-Reply-To: <136039@nixpkgs.nixlore.dev>
References: <136039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136039#issuecomment-939512395
X-GitHub-Login: jdreaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I'm at it, I also updated this PR to the latest version of `prowlarr` (https://github.com/Prowlarr/Prowlarr/releases/tag/v0.1.1.978) and implemented the `set -euo pipelfail` suggestion. I did an interactive rebase and force push to keep the commit structure. Here is the diff:

```diff
modified   pkgs/servers/prowlarr/default.nix
@@ -16,14 +16,14 @@ let
   }."${stdenv.hostPlatform.system}" or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
 
   hash = {
-    x64-linux_hash = "sha256-VaYuCMLgkNKFfBS1AglKMX4uV14i2RDskpO4EXdKJeA=";
-    arm64-linux_hash = "sha256-yih/5tWlpfCpiMBn+z+3pfcCHRut4bQ3/iMT+aj22FI=";
-    x64-osx_hash = "sha256-HJTinkFKwbPuYKracqqSmVBtZeaaeQ6Su8S3nm2X5PA=";
+    x64-linux_hash = "sha256-9DoqyotXAUha2TMSgDIot5PD8ABpfZ8gsshS1ypr5SY=";
+    arm64-linux_hash = "sha256-r22c70OuevRsF8gOHZOkkhlRtoD4nsTHnXF82elQIF8=";
+    x64-osx_hash = "sha256-6jVM4iSGT7tpagocI/1nuBPVvAegfFqsCfrz2fPKCI4=";
   }."${arch}-${os}_hash";
 
 in stdenv.mkDerivation rec {
   pname = "prowlarr";
-  version = "0.1.1.875";
+  version = "0.1.1.978";
 
   src = fetchurl {
     url = "https://github.com/Prowlarr/Prowlarr/releases/download/v${version}/Prowlarr.develop.${version}.${os}-core-${arch}.tar.gz";
modified   pkgs/servers/prowlarr/update.sh
@@ -1,7 +1,7 @@
 #!/usr/bin/env nix-shell
 #!nix-shell -i bash -p curl gnused nix-prefetch jq
 
-set -e
+set -eou pipefail
 
 if [ "$#" -ne 1 ]; then
     echo "Usage: $0 VERSION" >&2
```

I'll look at the systemd hardening suggestions next and test again with my personal NixOS flake config.
