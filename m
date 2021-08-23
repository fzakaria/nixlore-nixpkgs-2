From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [staging] xorg.xorgcffiles: 1.0.6 -> 1.0.7 broke transfig
Date: Mon, 23 Aug 2021 07:59:56 +0000
Message-ID: <135337.c903532173@nixpkgs.nixlore.dev>
In-Reply-To: <135337@nixpkgs.nixlore.dev>
References: <135337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135337#issuecomment-903532173
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed by bisecting down to https://gitlab.freedesktop.org/xorg/util/cf/-/commit/d47131ed97ee491bb883c29ec0b106e8d5acfcd3 with this tiny local change:

```diff
--- a/pkgs/servers/x11/xorg/overrides.nix
+++ b/pkgs/servers/x11/xorg/overrides.nix
@@ -833,6 +833,8 @@ self: super:
   });

   xorgcffiles = super.xorgcffiles.overrideAttrs (attrs: {
+    src = /home/slyfox/dev/git/xorg-cf-files;
+
     postInstall = lib.optionalString stdenv.isDarwin ''
       substituteInPlace $out/lib/X11/config/darwin.cf --replace "/usr/bin/" ""
     '';
```

I wonder why `LinuxDistribution == LinuxRedHat` matches for nixpkgs.
