From: "ChrisOboe" <ChrisOboe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xrandrHeads: only horizontal monitor setup is possible
Date: Thu, 03 Sep 2020 07:18:42 +0000
Message-ID: <96999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96999
X-GitHub-Login: ChrisOboe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


**Describe the bug**
When you configure multiple Monitors, via services.xserver.xrandrHeads, there is no possibility to configure that they are above each other.

**To Reproduce**
```
  services.xserver = {
    xrandrHeads = [
      { output = "DP-1"; primary=true;}
      { output = "HDMI-1"; monitorConfig = "Option \"Above\" \"multihead1\"";}
    ];
  };
```

results in the following xorg.conf:

```
Section "Monitor"
  Identifier "multihead2"
  
  Option "RightOf" "multihead1"

  Option "Above" "multihead1"
EndSection
```

Xorg ignores the "Above", since it already has a "RightOf".

---
GitHub: https://github.com/NixOS/nixpkgs/issues/96999
