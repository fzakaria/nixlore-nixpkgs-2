From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rxvt-unicode 9.31 gives prompt in the middle of the screen
Date: Wed, 05 Jul 2023 10:29:52 +0000
Message-ID: <241646.c1621482863@nixpkgs.nixlore.dev>
In-Reply-To: <241646@nixpkgs.nixlore.dev>
References: <241646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241646#issuecomment-1621482863
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"It's not a bug, it's a feature". Seriously, read this [thread](http://lists.schmorp.de/pipermail/rxvt-unicode/2023q2/002661.html). 
Personally I think it's stupid, but I know nothing about terminal emulation. There are two workarounds:

1. If you don't care about text rewrap when you shrink the window, set the resource `urxvt.rewrapMode: never`, which is basically what the default used to be before 9.30.

2. If you want to always rewrap text (I do) just set a very large initial geometry. The prompt will be always out of screen and it will be positioned on the first row when i3 resizes (shrink vertically) the window. I do `URxvt*geometry: 80x240+0+0` for this.

In any case, this is an upstream choice and I don't want to patch urxvt to go against it.
