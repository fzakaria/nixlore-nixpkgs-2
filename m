From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `fetchzip` can produce "mv: Permission denied" errors on certain zip-files
Date: Sat, 28 Aug 2021 11:34:40 +0000
Message-ID: <136030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136030
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Currently, if you try to run this derivation
```nix
{ pkgs ? import <nixpkgs> {} }:
with pkgs;
fetchzip {
  url = "https://files.sharetextures.com/file/Share-Textures/leaf_1-4K.zip";
  sha256 = "1mjyl7pln2c0a0hpqf3sjxmmq5hf33lgcy10fjpdr2km5d0i53yf";
}
```
You should be seeing something like this:
```
building '/nix/store/fs2v9xk20dwcq4wawnibhzaqwdkwcxsl-source.drv'...

trying https://files.sharetextures.com/file/Share-Textures/leaf_1-4K.zip
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 20.8M  100 20.8M    0     0  6204k      0  0:00:03  0:00:03 --:--:-- 6204k
unpacking source archive /build/leaf_1-4K.zip
mv: cannot remove '/build/unpack/leaf_1-4K/4K-leaf_1-specular.jpg': Permission denied
mv: cannot remove '/build/unpack/leaf_1-4K/4K-leaf_1-normal.jpg': Permission denied
mv: cannot remove '/build/unpack/leaf_1-4K/4K-leaf_1-displacement.jpg': Permission denied
mv: cannot remove '/build/unpack/leaf_1-4K/4K-leaf_1-diffuse.jpg': Permission denied
mv: cannot remove '/build/unpack/leaf_1-4K/4K-leaf_1-ao.jpg': Permission denied
builder for '/nix/store/fs2v9xk20dwcq4wawnibhzaqwdkwcxsl-source.drv' failed with exit code 1
error: build of '/nix/store/fs2v9xk20dwcq4wawnibhzaqwdkwcxsl-source.drv' failed
```
The reason for this is that the top-level directory of this zip file does not have write permissions, therefore the `mv` command fails:
```
$ ls -lah leaf_1-4K
dr-xr-xr-x 2 user users  140 Jul  2 00:30 .
```
I was able to fix this with the following patch to the `fetchzip` function:
```patch
diff --git a/pkgs/build-support/fetchzip/default.nix b/pkgs/build-support/fetchzip/default.nix
index b174c252fc0..8e814588af2 100644
--- a/pkgs/build-support/fetchzip/default.nix
+++ b/pkgs/build-support/fetchzip/default.nix
@@ -51,6 +51,7 @@ in {
       if [ -f "$unpackDir/$fn" ]; then
         mkdir $out
       fi
+      chmod 755 "$unpackDir/$fn"
       mv "$unpackDir/$fn" "$out"
     '' else ''
       mv "$unpackDir" "$out"
```
To me, this seems like an idempotent change, so it should not hurt any other derivations, while it can correct some of these "unusual" zip files. What do you think? Would this be okay as a PR?

### Steps To Reproduce
Steps to reproduce the behavior:
1. place the above derivation containing `fetchzip` into a file.
2. run `nix-build` on that file

### Expected behavior
I expect the derivation to work.

### Screenshots

### Additional context

### Notify maintainers
@SuperSandro2000 , sorry I dont know who else to ping.

### Metadata

---
GitHub: https://github.com/NixOS/nixpkgs/issues/136030
