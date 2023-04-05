From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: noto-fonts-cjk: does not display correctly since #166600
Date: Wed, 05 Apr 2023 14:11:11 +0000
Message-ID: <171976.c1497559444@nixpkgs.nixlore.dev>
In-Reply-To: <171976@nixpkgs.nixlore.dev>
References: <171976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171976#issuecomment-1497559444
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can (vaguely) reproduce @lilyinstarlight's comment:

In the Chromium Devtools console with "Electron Isolated Context" selected, for `process.versions.electron` I see "13.6.6" on stable and "22.2.0" on canary.

![CJK text not rendering in Discord message on stable](https://user-images.githubusercontent.com/25263210/230104432-79c243ee-8ad6-4d98-8c0a-4b365bae4d51.png)
![CJK text rendering in Discord message on canary](https://user-images.githubusercontent.com/25263210/230104598-a856e588-4031-41fe-91ee-d1d7c9ffc559.png)

```
ckie@cookiemonster ~ -> cat ~/.config/discord/settings.json | rg DEV
  "DANGEROUS_ENABLE_DEVTOOLS_ONLY_ENABLE_IF_YOU_KNOW_WHAT_YOURE_DOING": true,
```


I suppose we continue to wait. They changed their built-in font stack so that seems to be why the missing glyph glyph changed.
