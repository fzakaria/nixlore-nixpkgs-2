From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LightDM background no longer can be set to a simple color, conflicting with the documentation
Date: Wed, 17 Jun 2020 06:19:00 +0000
Message-ID: <90558.c645175669@nixpkgs.nixlore.dev>
In-Reply-To: <90558@nixpkgs.nixlore.dev>
References: <90558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90558#issuecomment-645175669
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the information. With this information I was able to get my system building again easily enough by instead using `services.xserver.displayManager.lightdm.greeters.gtk.extraConfig`. As an easy fix, maybe using `….greeters.*.extraConfig` should be suggested, but then, as <https://github.com/NixOS/rfcs/pull/42> may be moving slowly towards acceptance, maybe not.

> Not sure if we should update the description to respect the lowest common denominator or support both path and colour (either without any check as before or add an assertion).

Considering other NixOS options, it would seem typical to me to have two options, say `backgroundFile` and `backgroundColour`, with assertions as necessary. On another hand, maybe such options should be under `….greeters.*`, as the format in which a color must be specified could depend on the greeter.

(Edit, 2020-08-02: A more drastic solution in which some users might be interested is to switch to GDM, primarily for [other benefits](https://github.com/NixOS/nixpkgs/issues/43984#issuecomment-663804262).)
