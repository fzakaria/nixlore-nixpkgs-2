From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xserver: Generate readable config indentation
Date: Thu, 17 Jun 2021 01:24:00 +0000
Message-ID: <127157.c862842120@nixpkgs.nixlore.dev>
In-Reply-To: <127157@nixpkgs.nixlore.dev>
References: <127157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127157#issuecomment-862842120
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes unreadable mess like:

```
Section "InputClass"
  Identifier "libinput mouse configuration"
MatchDriver "libinput"
MatchIsPointer "on"

Option "AccelProfile" "adaptive"




Option "LeftHanded" "off"
Option "MiddleEmulation" "on"
Option "NaturalScrolling" "off"

Option "ScrollMethod" "twofinger"
Option "HorizontalScrolling" "on"
Option "SendEventsMode" "enabled"
Option "Tapping" "on"
Option "TappingDragLock" "on"
Option "DisableWhileTyping" "off"


EndSection
Section "InputClass"
  Identifier "libinput touchpad configuration"
MatchDriver "libinput"
MatchIsTouchpad "on"

Option "AccelProfile" "adaptive"




Option "LeftHanded" "off"
Option "MiddleEmulation" "on"
Option "NaturalScrolling" "off"

Option "ScrollMethod" "twofinger"
Option "HorizontalScrolling" "on"
Option "SendEventsMode" "enabled"
Option "Tapping" "on"
Option "TappingDragLock" "on"
Option "DisableWhileTyping" "off"


EndSection
```

New readable output:

```
Section "InputClass"
  Identifier "libinput mouse configuration"
  MatchDriver "libinput"
  MatchIsPointer "on"
  
  Option "AccelProfile" "adaptive"
  
  
  
  
  Option "LeftHanded" "off"
  Option "MiddleEmulation" "on"
  Option "NaturalScrolling" "off"
  
  Option "ScrollMethod" "button"
  Option "HorizontalScrolling" "on"
  Option "SendEventsMode" "enabled"
  Option "Tapping" "on"
  Option "TappingDragLock" "on"
  Option "DisableWhileTyping" "off"
  
  
EndSection
Section "InputClass"
  Identifier "libinput touchpad configuration"
  MatchDriver "libinput"
  MatchIsTouchpad "on"
  
  Option "AccelProfile" "adaptive"
  
  
  
  
  Option "LeftHanded" "off"
  Option "MiddleEmulation" "on"
  Option "NaturalScrolling" "off"
  
  Option "ScrollMethod" "twofinger"
  Option "HorizontalScrolling" "on"
  Option "SendEventsMode" "enabled"
  Option "Tapping" "on"
  Option "TappingDragLock" "on"
  Option "DisableWhileTyping" "off"
  
  
EndSection
```
