From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sway test flaky, blocks channel updates
Date: Wed, 21 Jun 2023 19:28:29 +0000
Message-ID: <238642.c1601553924@nixpkgs.nixlore.dev>
In-Reply-To: <238642@nixpkgs.nixlore.dev>
References: <238642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238642#issuecomment-1601553924
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some of the “cancelled” builds are cancelled due to it timing-out, e.g. https://hydra.nixos.org/build/218931684 and https://hydra.nixos.org/build/219234504;

Ah, right, thanks for the examples :)

> the reason there may be unrelated, though

Indeed, that seems to be to the gnome3-pinentry timeout that I wasn't aware of (so that part would be fixable).

> run locally here the things the tests wants to happen did always happen, but OCR was incredibly flaky and either did not detect them at the first try, or not at all

Weird, that shouldn't happen. OCR is slow but should be reliable. Not sure if this could be setup dependant. On Hydra it doesn't seem to be an issue.

> this is especially bad for pinentry because it closes after 10 seconds for reasons we have not dug into

That is indeed bad. Luckily @Synthetica9 already found a solution for the timeout in #238997.

> and the way it's used here does seem at least somewhat suspect, maybe using other tooling to list windows would be more appropriate?

I intentionally chose OCR to ensure that the (font) rendering works but it isn't required for ensuring that the windows are there.
The slowness of OCR is certainly a drawback though.
