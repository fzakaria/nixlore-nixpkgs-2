From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfs: 0.12.0 -> 0.12.1
Date: Sat, 02 Apr 2022 10:07:54 +0000
Message-ID: <164980.c1086607443@nixpkgs.nixlore.dev>
In-Reply-To: <164980@nixpkgs.nixlore.dev>
References: <164980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164980#issuecomment-1086607443
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I disagree with the `1.severity: security` label because we don't use the docker-compose.yaml file and because of that are not affected by the vulnerability. In fact, if I revert the version change to the version.go file with the following patch, the build output is bit-for-bit identical between the two versions.
```diff
--- a/pkgs/applications/networking/ipfs/default.nix
+++ b/pkgs/applications/networking/ipfs/default.nix
@@ -2,7 +2,7 @@
 
 buildGoModule rec {
   pname = "ipfs";
-  version = "0.12.0"; # When updating, also check if the repo version changed and adjust repoVersion below
+  version = "0.12.1"; # When updating, also check if the repo version changed and adjust repoVersion below
   rev = "v${version}";
 
   repoVersion = "12"; # Also update ipfs-migrator when changing the repo version
@@ -10,7 +10,7 @@ buildGoModule rec {
   # go-ipfs makes changes to it's source tarball that don't match the git source.
   src = fetchurl {
     url = "https://github.com/ipfs/go-ipfs/releases/download/${rev}/go-ipfs-source.tar.gz";
-    sha256 = "jWoMm/xIp3Zn/FiHWQ5/q39i6Lh4Fdoi9OdnRVc51Xk=";
+    sha256 = "sha256-fUExCvE6x5VFBl66y52DGvr8ZNSXZ6MYpVQP/D7X328=";
   };
 
   # tarball contains multiple files/directories
@@ -32,6 +32,9 @@ buildGoModule rec {
   outputs = [ "out" "systemd_unit" "systemd_unit_hardened" ];
 
   postPatch = ''
+    substituteInPlace 'version.go' --replace \
+      'const CurrentVersionNumber = "0.12.1"' \
+      'const CurrentVersionNumber = "0.12.0"'
     substituteInPlace 'misc/systemd/ipfs.service' \
       --replace '/usr/bin/ipfs' "$out/bin/ipfs"
     substituteInPlace 'misc/systemd/ipfs-hardened.service' \
```
