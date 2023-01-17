From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/7]_[staging]_stdenv:_gcc=5F11_=E2=86=92_gcc=5F12?=
Date: Tue, 17 Jan 2023 16:14:41 +0000
Message-ID: <206907.c1385671166@nixpkgs.nixlore.dev>
In-Reply-To: <206907@nixpkgs.nixlore.dev>
References: <206907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206907#issuecomment-1385671166
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's my understanding that some people still have bad issues with the new `xorgserver`, so why not decouple from PR #206805 by dropping the update from this PR?  The old one is fixable trivially:
```diff
--- a/pkgs/servers/x11/xorg/overrides.nix
+++ b/pkgs/servers/x11/xorg/overrides.nix
@@ -878,6 +878,8 @@ self: super:
           "--disable-tls"
         ];
 
+        NIX_CFLAGS_COMPILE = [ "-Wno-error=array-bounds" ];
+
         postInstall = ''
           rm -fr $out/share/X11/xkb/compiled # otherwise X will try to write in it
           ( # assert() keeps runtime reference xorgserver-dev in xf86-video-intel and others

```
