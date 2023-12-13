From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd 254: systemd-vconsole-setup fails in stage 1
Date: Wed, 13 Dec 2023 11:28:30 +0000
Message-ID: <257904.c1853743958@nixpkgs.nixlore.dev>
In-Reply-To: <257904@nixpkgs.nixlore.dev>
References: <257904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257904#issuecomment-1853743958
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to work around this by passing a full path to the font file.

```diff
   console = {
-    font = "ter-120n";
+    font = "${pkgs.terminus_font}/share/consolefonts/ter-120n.psf.gz";
   };
```

`setfont(8)` says:

```man
FILES
       /nix/store/h61z387009jczng21m881kr10lys2f2w-kbd-2.6.3/share/consolefonts
              The default font directory.

       /nix/store/h61z387009jczng21m881kr10lys2f2w-kbd-2.6.3/share/unimaps
              The default directory for Unicode maps.

       /nix/store/h61z387009jczng21m881kr10lys2f2w-kbd-2.6.3/share/consoletrans
              The default directory for screen mappings.
```

but the implementation links the fonts to `/etc`, how did this ever work?
