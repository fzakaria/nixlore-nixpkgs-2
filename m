From: "anoadragon453" <anoadragon453@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libuiohook: init at 1.2.2
Date: Sun, 17 Jul 2022 20:17:53 +0000
Message-ID: <181660.c1186600587@nixpkgs.nixlore.dev>
In-Reply-To: <181660@nixpkgs.nixlore.dev>
References: <181660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181660#issuecomment-1186600587
X-GitHub-Login: anoadragon453
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey @anoadragon453, does that look good? Just wanted your sign off before I went and squashed this.

Changes look good to me. Thanks for getting it compiling on MacOS!

> The tests seem to run fine on macOS, except I get an `error, scancode to keycode failed to convert back` at the end. I don't get a nonzero status code though, so not sure.

That error comes [from libuiohook's tests](https://github.com/kwhat/libuiohook/blob/d60dc93e510c35cac8c09dcc982bbb55aad59222/test/input_helper_test.c#L54-L56) when a keycode fails to be mapped correctly. I'm not too worried about this, because:

1. I don't expect all keycodes to be mapped correctly - there are some esoteric ones which may be different on different systems.
2. The tests running at least mean the library is importable :tada:

FWIW I received the same error on my system when building the library locally and running the tests, so it doesn't concern me too much. May be nice to update upstream to be a little clearer about what the error actually means though.
