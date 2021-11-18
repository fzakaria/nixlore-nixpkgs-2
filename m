From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] dotnet-sdk_3: 3.1.19 -> 3.1.21 + dotnet-sdk_5: 5.0.10 -> 5.0.12
Date: Thu, 18 Nov 2021 10:10:34 +0000
Message-ID: <142468.c972721704@nixpkgs.nixlore.dev>
In-Reply-To: <142468@nixpkgs.nixlore.dev>
References: <142468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142468#issuecomment-972721704
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you tell what URL it was fetching, and what the error code was?

The only diagnostic output from the script was:
```
couldn't find microsoft.netframework.referenceassemblies.net45 1.0.0
```
and
```
couldn't find nuget.librarymodel 5.9.1-rc.8
```
Looking these up in the deps.nix file yields:
```
https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/microsoft.netframework.referenceassemblies.net45/1.0.0/microsoft.netframework.referenceassemblies.net45.1.0.0.nupkg

https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/d1622942-d16f-48e5-bc83-96f4539e7601/nuget/v3/flat2/nuget.librarymodel/5.9.1-rc.8/nuget.librarymodel.5.9.1-rc.8.nupkg
```
To avoid fetching the artifacts twice in the create-deps script I modified it thusly:
```diff
diff --git a/pkgs/development/tools/build-managers/msbuild/create-deps.sh b/pkgs/development/tools/build-managers/msbuild/create-deps.sh
index c9bd4ba7eb6..15b997b2af5 100755
--- a/pkgs/development/tools/build-managers/msbuild/create-deps.sh
+++ b/pkgs/development/tools/build-managers/msbuild/create-deps.sh
@@ -15,9 +15,21 @@ mapfile -t repos < <(
         done
     )
 
-find .packages fake-home/.nuget/packages -name \*.nupkg -printf '%P\n' | sort -u |
-    while IFS= read file
-    do
+
+find .packages fake-home/.nuget/packages -name \*.nupkg -printf '%p\n' |
+    (
+     declare -A nupkg
+
+     while IFS= read file
+     do
+        ponly="${file#*?packages/}"
+        nupkg["$ponly"]="$file"
+     done
+
+     declare -a sorted
+     IFS=$'\n' sorted=( $(sort -u <<<"${!nupkg[*]}") )
+
+     for file in "${sorted[@]}"; do
         packagedir=$(dirname $file)
         version=$(basename $packagedir)
         package=$(dirname $packagedir)
@@ -38,8 +50,8 @@ find .packages fake-home/.nuget/packages -name \*.nupkg -printf '%P\n' | sort -u
             echo "couldn't find $package $version" >&2
             exit 1
         fi
+        sha256="$(nix-hash --type sha256 --flat --base32 "${nupkg["$file"]}")"
 
-        sha256=$(nix-prefetch-url "$url" 2>/dev/null)
         cat << EOL
   {
     name = "$package";
@@ -50,7 +62,8 @@ find .packages fake-home/.nuget/packages -name \*.nupkg -printf '%P\n' | sort -u
     };
   }
 EOL
-    done
+     done
+  )
 
 cat << EOL
 ]
```
which uses the already downloaded files instead of fetching it again.

> It would be nice to have a proper mirror list, but I've found that in practice the different mirrors don't have identical content for the packages.

At least, that explains why my modified script turned up a different hash for a single dependency, probably because it was downloaded from a different mirror before:
```diff
--- deps.nix	2021-11-11 16:22:53.500281686 +0100
+++ /tmp/newdeps	2021-11-12 09:37:45.439595602 +0100
@@ -364,7 +364,7 @@
     version = "16.6.1";
     src = fetchurl {
       url = "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/microsoft.net.test.sdk/16.6.1/microsoft.net.test.sdk.16.6.1.nupkg";
-      sha256 = "0jjdg468jc6pv2z764f3xc19lcr772nzjm9cjfqq3bqw8vkpzmhv";
+      sha256 = "188dd2imzd6iwhfxz5b8hfis3i0xgwjkpf3hd08vcvxy095ixb2b";
     };
   }
   {
```
