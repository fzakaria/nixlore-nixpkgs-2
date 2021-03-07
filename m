From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium uses Widevine despite having BSD-3 license
Date: Sun, 07 Mar 2021 11:19:58 +0000
Message-ID: <115275.c792260507@nixpkgs.nixlore.dev>
In-Reply-To: <115275@nixpkgs.nixlore.dev>
References: <115275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115275#issuecomment-792260507
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Chromium downloads the binaries itself and stores them in `$HOME/.config/chromium/WidevineCdm`

Oh, that's bad... :o
Seems like Debian fixed this with a custom patch (https://salsa.debian.org/mimi89999/chromium/-/commit/d21192e70824befdfeed5a5145275139cd6c4ffa) but from your linked issue that doesn't seem really good either:
- It won't remove WidevineCdm automatically for existing users
  - It won't be updated -> vulnerabilities will never be fixed (which is very bad!)
- It might break other stuff: https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=%23960454#54
  - I don't think this applies to us though (`enableWideVine=true` should manage it via the Nix store)

---

**Brief update:**
- `Widevine Content Decryption Module - Version: 4.10.1610.0` is also present on my system: 
![image](https://user-images.githubusercontent.com/7537109/110818429-89460880-828d-11eb-8692-ed7c0fc95bf0.png)

  - ~~`Version: 4.10.1610.0` seems outdated, not sure though... (maybe it won't be downloaded anymore / it could be fixed now)~~ Apparently not but looking at https://github.com/brave/brave-browser/issues/7831 this version is already more than one year old!
- I cannot get any DRM demos to work so maybe the code will only download the binaries but not execute them (which is still bad but at least a bit better).
  - https://bitmovin.com/demos/drm
  - https://shaka-player-demo.appspot.com/demo/#audiolang=en-US;textlang=en-US;uilang=en-US;panel=HOME;build=compiled
- This even happens with chrome://settings/content/protectedContent set to "Blocked".
  - It's disabled then but it will still be (re-)downloaded automatically.
