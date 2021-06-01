From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] nyxt: fix on darwin
Date: Tue, 01 Jun 2021 19:04:56 +0000
Message-ID: <125113.c852373692@nixpkgs.nixlore.dev>
In-Reply-To: <125113@nixpkgs.nixlore.dev>
References: <125113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125113#issuecomment-852373692
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After further debugging, it seems likely that the keyboard input problem is caused by Nyxt itself. I traced the [`on-signal-key-press-event`](https://github.com/atlas-engineer/nyxt/blob/f1b697476bf92816ba1050812f63981a62497e82/source/renderer-gtk.lisp#L445) function, and it seems GTK is passing the key press event correctly.

Here's the result of pressing "a" in a Nyxt window:
``` 
0: (NYXT::ON-SIGNAL-KEY-PRESS-EVENT #<NYXT:USER-WINDOW {10033BF663}> #S(GDK:GDK-EVENT-KEY :TYPE :KEY-PRESS :WINDOW #<GDK:GDK-WINDOW {100A39BF83}> :SEND-EVENT NIL :TIME 57662196 :STATE NIL :KEYVAL 97 :LENGTH 1 :STRING "a" :HARDWARE-KEYCODE 0 :GROUP 0 :IS-MODIFIER 0))
  0: NYXT::ON-SIGNAL-KEY-PRESS-EVENT returned NIL
```
Looking around the code, there seems to be some Darwin-specific workaround for key handling, so that looks kind of suspicious:
https://github.com/atlas-engineer/nyxt/blob/f1b697476bf92816ba1050812f63981a62497e82/source/renderer-gtk.lisp#L11-L19
