From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Characters from Zapf Dingbats in PDF are not rendered (poppler/fontconfig)
Date: Thu, 18 Jun 2020 03:11:08 +0000
Message-ID: <90705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90705
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Opening [this PDF](https://web.archive.org/web/20160818132612if_/http://thyer.name/phd-thesis/thesis-thyer.pdf), it's missing the check / X marks ✓ ✗ on pages 84-87. Chrome, Firefox, Adobe Reader, and mupdf all render fine, but Evince draws ▯ boxes and Okular draws nothing, so it seems to be poppler-related.

Investigating the properties in Okular/evince it seems that the glyphs are from ZapfDingbats, and it's trying to substitute with Noto Sans Regular. According to https://gitlab.freedesktop.org/poppler/poppler/-/issues/926 the issue is "a broken system fontconfig configuration". I haven't done anything noteworthy with the fonts so the issue is really with NixOS's fontconfug defaults.

In particular NixOS doesn't ship the URW fonts recommended by poppler; AFAICT they are not even packaged. Instead there is the default font FreeSerif. Maybe the Ghostscript fonts would fix it too but I haven't tested.

**To Reproduce**
Steps to reproduce the behavior:
1. Open https://web.archive.org/web/20160818132612if_/http://thyer.name/phd-thesis/thesis-thyer.pdf in evince/okular
2. Go to page 84

**Expected behavior**
Checkmarks render correctly

**Screenshots**
Correct rendering:
![Correct](https://user-images.githubusercontent.com/322214/84972485-31061f80-b0dc-11ea-9783-f9498d60141c.png)

**Fix**
FreeSerif contains the characters and seems to render them just fine. I added this to local.conf:
```
  <alias binding="same">
    <family>Zapf Dingbats</family>
    <accept>
      <family>FreeSerif</family>
    </accept>
  </alias>
```
But there are [14 standard fonts](https://en.wikipedia.org/wiki/PDF#Standard_Type_1_Fonts_(Standard_14_Fonts)), so this needs more work.

**Notify maintainers**
Nobody specifically maintains the default fonts in NixOS. The last interesting commits were https://github.com/NixOS/nixpkgs/pull/67667 by @worldofpeace / @jtojnar and https://github.com/NixOS/nixpkgs/commit/2214b638a7ddc7845eacfdc74fedd786c7d6e344 by @ttuegel.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.16, NixOS, 20.09 (Nightingale)` (based on 029a5de08390bb03c3f44230b064fd1850c6658a)
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`

Maintainer information:
```yaml
# a list of nixos modules affected by the problem
module: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/fonts/fontconfig.nix
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/90705
