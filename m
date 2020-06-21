From: "pwetzel" <pwetzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinput: ensure that we only apply touchpad options to touchpads
Date: Sun, 21 Jun 2020 01:29:18 +0000
Message-ID: <90635.c647065843@nixpkgs.nixlore.dev>
In-Reply-To: <90635@nixpkgs.nixlore.dev>
References: <90635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90635#issuecomment-647065843
X-GitHub-Login: pwetzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I screwed up. I thought I saw good news in the X log and scrolling worked and I didn't push it any further. Sorry. I confirm that this breaks touchpad function like tap-to-click.

The approach in the PR seems like it should have worked. MatchTag is described here[1], and my laptop has a log entry like this:
`xserver-wrapper[854]: (II) event5  - Elan Touchpad: is tagged by udev as: Touchpad`

I just tried lowercase `touchpad` as the tag, still didn't work. I tried `MatchIsTouchpad "on"` as suggested above and that did work.

@eadwu, I think you're suggesting there's a better way to go about solving this problem? It seems like good UX to have the default libinput snippet (very much targeted at trackpads) only apply to trackpads. This was obviously the wrong way to do it, but an implementation with `MatchIsTouchpad` might be?

[1] https://fedoraproject.org/wiki/Input_device_configuration#InputClasses
