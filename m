From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rxvt-unicode-emoji: variant of rxvt-unicode with emoji support
Date: Sat, 05 Feb 2022 22:17:57 +0000
Message-ID: <157283.rc800105266@nixpkgs.nixlore.dev>
In-Reply-To: <157283.patch.7b937e915298@nixpkgs.nixlore.dev>
References: <157283@nixpkgs.nixlore.dev> <157283.patch.7b937e915298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157283#discussion_r800105266
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/rxvt-unicode/default.nix b/pkgs/applications/terminal-emulators/rxvt-unicode/default.nix
> @@ -22,6 +23,16 @@ let
>      genericName = pname;
>      categories = "System;TerminalEmulator;";
>    };
> +
> +  fetchPatchFromAUR = { package, name, rev, sha256 }:
> +    fetchpatch rec {
> +      url = "https://aur.archlinux.org/cgit/aur.git/plain/${name}?h=${package}&id=${rev}";
> +      postFetch = ''

I've just found a better way to adjust the paths: just set `extraPrefix = "";`.
```patch
diff --git a/pkgs/applications/terminal-emulators/rxvt-unicode/default.nix b/pkgs/applications/terminal-emulators/rxvt-unicode/default.nix
index ba90f812777..0e9402cf495 100644
--- a/pkgs/applications/terminal-emulators/rxvt-unicode/default.nix
+++ b/pkgs/applications/terminal-emulators/rxvt-unicode/default.nix
@@ -27,10 +27,7 @@ let
   fetchPatchFromAUR = { package, name, rev, sha256 }:
     fetchpatch rec {
       url = "https://aur.archlinux.org/cgit/aur.git/plain/${name}?h=${package}&id=${rev}";
-      postFetch = ''
-        # Rewrite the filepaths for `patch -p1` compatibility
-        sed -E 's@^([+-]{3} )@\1u/@' -i "$out"
-      '';
+      extraPrefix = "";
       inherit name sha256;
     };
 in
@@ -62,13 +59,13 @@ stdenv.mkDerivation {
       name = "enable-wide-glyphs.patch";
       package = "rxvt-unicode-truecolor-wide-glyphs";
       rev = "69701a09c2c206233952b84bc966407f6774f1dc";
-      sha256 = "1yc5anfk7m4kafgn5hfimnrk5g57qc30fhqq4v2b14q51bsj9355";
+      sha256 = "0jfcj0ahky4dxdfrhqvh1v83mblhf5nak56dk1vq3bhyifdg7ffq";
     })
     (fetchPatchFromAUR {
       name = "improve-font-rendering.patch";
       package = "rxvt-unicode-truecolor-wide-glyphs";
       rev = "69701a09c2c206233952b84bc966407f6774f1dc";
-      sha256 = "0shzfnmqvqms1kgsfpjf4dirh57xsrv2q5vlvikiqk8w7829dzi6";
+      sha256 = "1jj5ai2182nq912279adihi4zph1w4dvbdqa1pwacy4na6y0fz9y";
     })
   ] else [
     ./patches/9.06-font-width.patch
```
