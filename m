From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sane doesn't see sane-airscan
Date: Mon, 31 Aug 2020 05:23:11 +0000
Message-ID: <96635.c683556173@nixpkgs.nixlore.dev>
In-Reply-To: <96635@nixpkgs.nixlore.dev>
References: <96635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96635#issuecomment-683556173
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have idea how to do that in NixOS? Modify package of sane-airscan directly (I have local clone of nixpkgs)?

That's not possible without some hacking. Try this ugly patch to Nixpkgs:

```patch
diff --git i/pkgs/applications/graphics/sane/config.nix w/pkgs/applications/graphics/sane/config.nix
index 2ef1e26f5ac..a7c8db8d39b 100644
--- i/pkgs/applications/graphics/sane/config.nix
+++ w/pkgs/applications/graphics/sane/config.nix
@@ -16,7 +16,14 @@ let installSanePath = path: ''
           if [ "$name" = "dll.conf" ] || [ "$name" = "saned.conf" ] || [ "$name" = "net.conf" ]; then
             cat "$conf" >> "$out/etc/sane.d/$name"
           else
-            symlink "$conf" "$out/etc/sane.d/$name"
+            if [ "$name" = airscan.conf ]; then
+              cat "$conf" > "$out/etc/sane.d/$name"
+              echo '[debug]' >> "$out/etc/sane.d/$name"
+              echo 'trace = ~/airscan/trace' >> "$out/etc/sane.d/$name"
+              echo 'enable = true' >> "$out/etc/sane.d/$name"
+            else
+              symlink "$conf" "$out/etc/sane.d/$name"
+            fi
           fi
         done
       fi
diff --git i/pkgs/top-level/all-packages.nix w/pkgs/top-level/all-packages.nix
index 04e10fd7c1b..4569d5fb399 100644
--- i/pkgs/top-level/all-packages.nix
+++ w/pkgs/top-level/all-packages.nix
@@ -27066,6 +27066,8 @@ in
 
   mkSaneConfig = callPackage ../applications/graphics/sane/config.nix { };
 
+  mySaneConf = mkSaneConfig { paths = [ sane-airscan ]; };
+
   sane-frontends = callPackage ../applications/graphics/sane/frontends.nix { };
 
   sanoid = callPackage ../tools/backup/sanoid { };
```

And then, run whatever command you need to run with:

```
env SANE_CONFIG_DIR=$(nix-build -A mySaneConf)/etc/sane.d
```
