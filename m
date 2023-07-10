From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] groff: 1.22.4 -> 1.23.0
Date: Mon, 10 Jul 2023 22:01:24 +0000
Message-ID: <241870.c1629790580@nixpkgs.nixlore.dev>
In-Reply-To: <241870@nixpkgs.nixlore.dev>
References: <241870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241870#issuecomment-1629790580
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the helpful comment and question, @toonn, much appreciated! It made me rethink about my idea. To answer your questions:

> Would it have to change configureFlags?

There might be other ways, but it's the "easiest" I've found so far.

> Won't that cause a rebuild of groff and therefore almost anything with man pages?

I'm afraid yes, so that approach is very likely highly undesirable.

> It seems like groff should be respecting locale settings.

There is a whole [email thread over on the groff mailing list](https://lists.gnu.org/archive/html/groff/2023-07/msg00069.html) that does into the detail about selecting the papersize (on the fly), which helped me understand a bit of the history of why things are the way they are.

I'm uncertain whether the locale is a good reference to derive the preferred papersize from. Linux systems seem to offer `/etc/papersize` (and groff does query it in its configure script), yet Darwin and OpenBSD (my two main systems) do not have it. Le sigh.

I'll keep digging for another way to customize the groff default paper format from within the nixpkgs package.
