From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] services.xorg.config: Extend docs
Date: Thu, 17 Jun 2021 02:10:34 +0000
Message-ID: <127166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127166
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I was surprised that my config had no effect.

Because in Xorg, the last config takes precedence, I had to use `mkAfter` to make mine the most specific, e.g.:

```nix
{
  # xinput to set my preferred scroll behaviour for the Tex Shinobi,
  # via `xorg.conf` so that it also applies when re-plugged.

  services.xserver.config = lib.mkAfter ''
    # Instead of:
    #     xinput set-int-prop "USB-HID Keyboard Mouse" "libinput Scroll Method Enabled" 8 0 0 1
    # See: https://bbs.archlinux.org/viewtopqic.php?pid=1941373#p1941373
    # `0 0 1` translates to `button`, see https://www.mankier.com/4/libinput
    # in section `libinput Scroll Method Enabled`.

    Section "InputClass"
      Identifier   "Tex Shinobi scroll settings"
      MatchDriver  "libinput"
      MatchProduct "USB-HID Keyboard Mouse"
      Option       "ScrollMethod" "button"
    EndSection
  '';
}
```

###### Things done

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/127166
base-commit: 961cae37edeb34b5dec8060e49e5abbde3af9c00
