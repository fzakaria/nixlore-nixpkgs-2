From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinput: ensure that we only apply touchpad options to touchpads
Date: Sun, 21 Jun 2020 00:41:32 +0000
Message-ID: <90635.c647062369@nixpkgs.nixlore.dev>
In-Reply-To: <90635@nixpkgs.nixlore.dev>
References: <90635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90635#issuecomment-647062369
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks the application of the libinput configuration for touchpads (at least for me). It doesn't break libinput since that is handled separately by another configuration file I believe. So the touchpad would still work but any custom options wouldn't be applied (basically rendering the module useless).

I believe this was a configuration error on the part of the user. The `ScrollMethod` can be configured with `services.xserver.libinput.scrollMethod` and there are other ways as well to override the configuration (`xorg.conf.d` or figure out the order of application for the rules in the generated `xserver.conf`) which probably should've been tested as well beforehand.

Anyway, the proper way of identifying only touchpads would probably be `MatchIsTouchpad`, I'm not sure where `MatchTag` came from or how the tag is actually set (first few results from google didn't pull anything up).

Source: My libinput settings weren't applied and thus broke my tap-to-click, button layout, etc.
