From: "rrix" <rrix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koreader: 2022.08 -> 2023.04
Date: Mon, 01 May 2023 17:51:38 +0000
Message-ID: <197418.c1530008428@nixpkgs.nixlore.dev>
In-Reply-To: <197418@nixpkgs.nixlore.dev>
References: <197418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197418#issuecomment-1530008428
X-GitHub-Login: rrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, koreader relies on [a vendored patch to luajit](https://github.com/koreader/koreader-base/commit/4216c40d662660c9bbc48e79893b437e97518254) to enable table.pack from lua 5.2 without pulling in the rest of lua 5.2. I'm not sure that shipping an overridden luajit like this is a reasonable solution but it does work for local workaround. An alternative that would keep from requiring a modified luajit would be to revert any use of table.pack to `{...}` in a fresh patch?

I also had to make some changes to get noto-fonts ttfs to load inside of koreader, I'm not sure I did that correctly, but it loads my books :)

```
  patchedLuajit = luajit.overrideAttrs (old: old // {
    patches = (old.patches or []) ++ [
      (builtins.fetchurl {
        url = "https://raw.githubusercontent.com/koreader/koreader-base/4216c40d662660c9bbc48e79893b437e97518254/thirdparty/luajit/koreader-luajit-enable-table_pack.patch";
        sha256 = "00wr4q4w5s4k5na7sganvzwmkx7vgbmavi3k54v6y780pyqqm9j8";
        
      })

      # /home/rrix/org/data/20/220111T131644.714641/koreader-luajit-enable-table_pack.patch
    ]; 
  });

  koreader' = unpatched.overrideAttrs (old: old // {
    installPhase = old.installPhase + ''
      ln -s "${pkgs.noto-fonts}/share/fonts/noto/NotoSans[wdth,wght].ttf" $out/lib/koreader/fonts/NotoSans-Regular.ttf
      ln -s "${pkgs.noto-fonts}/share/fonts/noto/NotoSans[wdth,wght].ttf" $out/lib/koreader/fonts/NotoSans-Bold.ttf
      ln -s "${pkgs.noto-fonts}/share/fonts/noto/NotoSans[wdth,wght].ttf" $out/lib/koreader/fonts/NotoSans-Italic.ttf
    '';
  });
  koreader'' = koreader'.override { luajit = patchedLuajit; };
```

I have `koreader''` shoved into pkgs.koreader as an overlay and can start up and load english epubs.
