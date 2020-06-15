From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ejabberd: 20.03 -> 20.04
Date: Mon, 15 Jun 2020 15:42:43 +0000
Message-ID: <90462.c644212788@nixpkgs.nixlore.dev>
In-Reply-To: <90462@nixpkgs.nixlore.dev>
References: <90462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90462#issuecomment-644212788
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, that's a different unrelated failure. Which might be fixed by a sleep in there, yes.
What I'm talking about is the client failing [like this](https://gist.github.com/ajs124/8ef26ee865cc7aaa9be4947d3744280e).

What's weird is that it works in the prosody test, which calls the exact same client code.

Aha! 8aea5288725688f7f71bf12c8ee1bb83147b22c6 is probably at fault then. The test works again when reverting it at least. @NinjaTrappeur could you maybe look into this? Seems like the ejabberd test might not be configured for some of the features this is trying to test now.
