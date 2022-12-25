From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tcb: shadow hardening
Date: Sun, 25 Dec 2022 19:39:51 +0000
Message-ID: <109457.c1364729334@nixpkgs.nixlore.dev>
In-Reply-To: <109457@nixpkgs.nixlore.dev>
References: <109457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109457#issuecomment-1364729334
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli  right now I don't know how to automatically create `shadow` files in `/etc/tcb/${users}/` directorys. without using intermediate step of converting the file `/etc/shadow` to `/etc/tcb/${users}/shadow` using the `tcb_convert` utility.

The suggested build flag didn't help either:
```diff
diff --git a/pkgs/tools/security/tcb/default.nix b/pkgs/tools/security/tcb/default.nix
index 63b252be952..35de1dc9ea8 100644
--- a/pkgs/tools/security/tcb/default.nix
+++ b/pkgs/tools/security/tcb/default.nix
@@ -28,6 +28,10 @@ stdenv.mkDerivation rec {
       --replace "INCLUDEDIR = \$(PREFIX)/include" "INCLUDEDIR = $dev/include"
   '';

+  CFLAGS = [
+    "-DENABLE_SETFSUGID"
+  ];
+
   meta = with lib; {
     description = "Alternative password shadowing scheme";
     longDescription = ''
```

```
systemctl cat nscd | grep LD_LIBRARY_PATH
Environment="LD_LIBRARY_PATH=/nix/store/07ccvqbj89943b0vwcmqzd9la7jfzka0-systemd-252.1/lib:/nix/store/jci59xwz7pkj4rysn17sjsqzdgkqmvnf-tcb-1.2/lib"
```
Library libnss_tcb.so.2 not found.
