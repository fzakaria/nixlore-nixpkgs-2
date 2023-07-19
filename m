From: "nrhtr" <nrhtr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: util-linuxMinimal
Date: Wed, 19 Jul 2023 07:34:36 +0000
Message-ID: <244000.c1641570816@nixpkgs.nixlore.dev>
In-Reply-To: <244000@nixpkgs.nixlore.dev>
References: <244000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244000#issuecomment-1641570816
X-GitHub-Login: nrhtr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`configure: WARNING: non-linux system; not building mount`

It seems like this results in a non-existent "mount" output, which presumably Nix does not like.

The following patch allows it to build on my system (aarch64-darwin). I can open a PR (or anyone can feel free) if this is reasonable (does it even make sense to have empty store paths as outputs?).

```
diff --git a/pkgs/os-specific/linux/util-linux/default.nix b/pkgs/os-specific/linux/util-linux/default.nix
index bd87c07879c..8cd7dfe5619 100644
--- a/pkgs/os-specific/linux/util-linux/default.nix
+++ b/pkgs/os-specific/linux/util-linux/default.nix
@@ -111,6 +111,11 @@ stdenv.mkDerivation rec {
   enableParallelBuilding = true;

   postInstall = ''
+    # builds on darwin do not produce all binaries
+    # so these outputs won't exist otherwise
+    mkdir -p "$mount"
+    mkdir -p "$swap"
+
     moveToOutput bin/mount "$mount"
     moveToOutput bin/umount "$mount"
     ln -svf "$mount/bin/"* $bin/bin/
```
