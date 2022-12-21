From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_xorg.xorgserver:_1.20.14_=E2=86=92_21.1.7?=
Date: Wed, 21 Dec 2022 02:28:50 +0000
Message-ID: <206805.c1360726094@nixpkgs.nixlore.dev>
In-Reply-To: <206805@nixpkgs.nixlore.dev>
References: <206805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206805#issuecomment-1360726094
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only thing that causes me suspicion is the indentation of the ServerLayout section. ¿Could you attempt to set the config manually with the indentation corrected @jyooru?

From this:

```
Section "ServerLayout"
  Identifier "Layout[all]"
  
  # Reference the Screen sections for each driver.  This will
  # cause the X server to try each in turn.
  Screen "Screen-amdgpu[0]"
Screen "Screen-radeon[0]"
Screen "Screen-nouveau[0]"
Screen "Screen-modesetting[0]"
Screen "Screen-fbdev[0]"

EndSection
```

to this:

```
Section "ServerLayout"
  Identifier "Layout[all]"
  
  # Reference the Screen sections for each driver.  This will
  # cause the X server to try each in turn.
  Screen "Screen-amdgpu[0]"
  Screen "Screen-radeon[0]"
  Screen "Screen-nouveau[0]"
  Screen "Screen-modesetting[0]"
  Screen "Screen-fbdev[0]"

EndSection
```
