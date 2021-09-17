From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hydra's webkit-gtk is a cache-miss for anyone with nixpkgs.config.pulseaudio enabled...
Date: Fri, 17 Sep 2021 22:37:34 +0000
Message-ID: <138332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138332
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Synopsis:

I'm having to constantly rebuild webkit gtk, I asked in Matrix and Sushi Dude informed me:

From IRC

```
Sushi Dude
nixpkgs.config.pulseaudio = true; requires building libopenmpt from source which gst_all_1.gst-plugins-bad depends on which webkitgtk depends on. https://github.com/NixOS/nixpkgs/pull/136735

colemickens 🏳️‍🌈
I guess I do see that, but what has changed exactly? that just looks like a rename?
And yes, you hit the nail on the head, I've been seeing libopenmpt building too and wondering what that was all about

Sushi Dude
libopenmpt is dependent on that config option and that pull request added libopenmpt as a dependency to gst_all_1.gst-plugins-bad.

colemickens 🏳️‍🌈
oh oh oh okay, I see.
yeesh, do we have an issue for this? even just as an fyi?
(not trying to sign you up necessarily, and I really appreciate you chiming in!)

Sushi Dude
The package variants that nixpkgs.config options produce should be cached, but they are not.

colemickens 🏳️‍🌈
So, I guess this is the first time anyone's noticed that a browser output depends on a nixpkgs.config ?
But that doesn't seem right, wouldn't one of the other browser packages have fallen into this trap before and caused complaints from users?
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. ...
2. ...
3. ...

### Expected behavior

We should be building and caching builds of webkit that users are likely encountering.

My question is --

1. how have we never hit this before?
2. Why do we not cache packages built with this config that desktop users are likely to employ (similarly, why bother building browsers and caching them that don't have pulseaudio enabled)?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138332
