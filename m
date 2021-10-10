From: "jdreaver" <jdreaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prowlarr: init at 0.1.1.978
Date: Sun, 10 Oct 2021 20:58:23 +0000
Message-ID: <136039.c939551584@nixpkgs.nixlore.dev>
In-Reply-To: <136039@nixpkgs.nixlore.dev>
References: <136039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136039#issuecomment-939551584
X-GitHub-Login: jdreaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt I found a similar solution that uses the API and `jq` to sort the versions as strings. Here is the diff:

```diff
modified   pkgs/servers/prowlarr/update.sh
@@ -3,14 +3,6 @@
 
 set -eou pipefail
 
-if [ "$#" -ne 1 ]; then
-    echo "Usage: $0 VERSION" >&2
-    echo "Example: $0 0.1.1.875" >&2
-    exit 1
-fi
-
-version=$1
-
 dirname="$(dirname "$0")"
 
 updateHash()
@@ -33,23 +25,25 @@ updateVersion()
     sed -i "s/version = \"[0-9.]*\";/version = \"$1\";/g" "$dirname/default.nix"
 }
 
+currentVersion=$(cd $dirname && nix eval --raw -f ../../.. prowlarr.version)
+
 # N.B. Prowlarr is still in development, so
 # https://api.github.com/repos/Prowlarr/Prowlarr/releases/latest
-# returns nothing. Instead, we require the release as an argument. Go
-# to https://github.com/Prowlarr/Prowlarr/releases to see releases.
-
-# currentVersion=$(cd $dirname && nix eval --raw -f ../../.. prowlarr.version)
+# returns nothing. Once this endpoint returns something, we should use
+# it. Until then, we use jq to sort releases as strings, which is
+# error-prone, so please verify the latest version used!
 
 # latestTag=$(curl https://api.github.com/repos/Prowlarr/Prowlarr/releases/latest | jq -r ".tag_name")
 # latestVersion="$(expr $latestTag : 'v\(.*\)')"
+latestVersion=$(curl https://api.github.com/repos/Prowlarr/Prowlarr/git/refs/tags | jq '. | map(.ref) | sort | .[-1]' -r | sed 's|refs/tags/v||')
 
-# if [[ "$currentVersion" == "$latestVersion" ]]; then
-#     echo "Prowlarr is up-to-date: ${currentVersion}"
-#     exit 0
-# fi
+if [[ "$currentVersion" == "$latestVersion" ]]; then
+    echo "Prowlarr is up-to-date: ${currentVersion}"
+    exit 0
+fi
 
-updateVersion $version
+updateVersion $latestVersion
 
-updateHash $version x64 linux
-updateHash $version arm64 linux
-updateHash $version x64 osx
+updateHash $latestVersion x64 linux
+updateHash $latestVersion arm64 linux
+updateHash $latestVersion x64 osx
```

I manually changed the file version and hashes to dummy files, and I got the script to work as a passthru:

Before:

```diff
diff --git a/pkgs/servers/prowlarr/default.nix b/pkgs/servers/prowlarr/default.nix
index 511217a48f1..caa8fbe2900 100644
--- a/pkgs/servers/prowlarr/default.nix
+++ b/pkgs/servers/prowlarr/default.nix
@@ -16,14 +16,14 @@ let
   }."${stdenv.hostPlatform.system}" or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
 
   hash = {
-    x64-linux_hash = "sha256-9DoqyotXAUha2TMSgDIot5PD8ABpfZ8gsshS1ypr5SY=";
-    arm64-linux_hash = "sha256-r22c70OuevRsF8gOHZOkkhlRtoD4nsTHnXF82elQIF8=";
-    x64-osx_hash = "sha256-6jVM4iSGT7tpagocI/1nuBPVvAegfFqsCfrz2fPKCI4=";
+    x64-linux_hash = "sha256-FAKE";
+    arm64-linux_hash = "sha256-FAKE";
+    x64-osx_hash = "sha256-FAKE";
   }."${arch}-${os}_hash";
 
 in stdenv.mkDerivation rec {
   pname = "prowlarr";
-  version = "0.1.1.978";
+  version = "0.0.1";
 
   src = fetchurl {
     url = "https://github.com/Prowlarr/Prowlarr/releases/download/v${version}/Prowlarr.develop.${version}.${os}-core-${arch}.tar.gz";
```

```
$ nix-shell maintainers/scripts/update.nix --argstr package prowlarr
this derivation will be built:
  /nix/store/z2f9yfxpk9bhr0vg0gm5ls4ca4i9mgwa-packages.json.drv
building '/nix/store/z2f9yfxpk9bhr0vg0gm5ls4ca4i9mgwa-packages.json.drv'...

Going to be running update for following packages:
 - prowlarr-0.0.1

Press Enter key to continue...

Running update for:
 - prowlarr-0.0.1: UPDATING ...
 - prowlarr-0.0.1: DONE.

Packages updated!
```

```
$ git diff
$
```
