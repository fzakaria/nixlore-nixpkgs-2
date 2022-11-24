From: "dguenther" <dguenther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvscode-server: 1.69.2 -> 1.73.1
Date: Thu, 24 Nov 2022 19:44:44 +0000
Message-ID: <201715.c1326799041@nixpkgs.nixlore.dev>
In-Reply-To: <201715@nixpkgs.nixlore.dev>
References: <201715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201715#issuecomment-1326799041
X-GitHub-Login: dguenther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the update! Tested this on x86_64-darwin running macOS 13.0.1 by running `nix-build ../nixpkgs -A openvscode-server --pure`. I received the following error:

```
npm ERR! gyp http GET https://nodejs.org/download/release/v16.18.1/node-v16.18.1-headers.tar.gz
npm ERR! gyp WARN install got an error, rolling back install
npm ERR! gyp ERR! configure error 
npm ERR! gyp ERR! stack Error: This is most likely not a problem with node-gyp or the package itself and
npm ERR! gyp ERR! stack is related to network connectivity. In most cases you are behind a proxy or have bad 
npm ERR! gyp ERR! stack network settings.
```

Which seems to manifest as a result of trying to download node headers, which it shouldn't be doing. I was able to fix the issue with the following patch:

```diff
diff --git a/pkgs/servers/openvscode-server/default.nix b/pkgs/servers/openvscode-server/default.nix
index 11bd2b638f3..e4f558c790b 100644
--- a/pkgs/servers/openvscode-server/default.nix
+++ b/pkgs/servers/openvscode-server/default.nix
@@ -59,13 +59,6 @@ in stdenv.mkDerivation rec {
     outputHash = "sha256-7UBXigQj7c+fuHPIM5BbRe02DuL+cs6VbQ/D84Yk8i4=";
   };
 
-  # Extract the Node.js source code which is used to compile packages with
-  # native bindings
-  nodeSources = runCommand "node-sources" {} ''
-    tar --no-same-owner --no-same-permissions -xf ${nodejs.src}
-    mv node-* $out
-  '';
-
   nativeBuildInputs = [
     nodejs yarn' python3 pkg-config makeWrapper git jq moreutils
   ];
@@ -102,9 +95,9 @@ in stdenv.mkDerivation rec {
 
     # set offline mirror to yarn cache we created in previous steps
     yarn --offline config set yarn-offline-mirror "${yarnCache}"
-  '' + lib.optionalString stdenv.isLinux ''
+
     # set nodedir, so we can build binaries later
-    npm config set nodedir "${nodeSources}"
+    npm config set nodedir "${nodejs}"
   '';
 
   buildPhase = ''
```

And tested starting openvscode-server and installing the rust-analyzer plugin to make sure it works. Since it passes the ofborg tests, I think it'd be okay to merge this, but it'd be nice to apply the above patch and retest on x86_64-linux at some point.
