From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qemu-5.2.0 build on unstable possibly broken.
Date: Tue, 02 Feb 2021 14:29:10 +0000
Message-ID: <111651.c771672937@nixpkgs.nixlore.dev>
In-Reply-To: <111651@nixpkgs.nixlore.dev>
References: <111651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111651#issuecomment-771672937
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Check with this patch:
```
diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
index 0f585a3f613..b381008d9e5 100644
--- a/pkgs/applications/virtualization/qemu/default.nix
+++ b/pkgs/applications/virtualization/qemu/default.nix
@@ -143,7 +143,7 @@ stdenv.mkDerivation rec {

   postFixup = ''
     # the .desktop is both invalid and pointless
-    rm -f $out/share/applications/qemu.desktop
+    test -e $out/share/applications/qemu.desktop && rm -f $out/share/applications/qemu.desktop

     # copy qemu-ga (guest agent) to separate output
     mkdir -p $ga/bin

```
