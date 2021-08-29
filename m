From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] portaudio: remove Werror
Date: Sun, 29 Aug 2021 23:07:34 +0000
Message-ID: <136060.c907893154@nixpkgs.nixlore.dev>
In-Reply-To: <136060@nixpkgs.nixlore.dev>
References: <136060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136060#issuecomment-907893154
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Werror is just too strict, it's handy for dev work but it's annoying for downstreams that just want to use the package without having to deal with fallout on every compiler upgrade. Why keep doing extra work that doesn't bring any value (IMO)?
> 
> If upstream has an erroneously `-Werror` that doesn't even work, why can't we patch it there?

They use pesky autotools, which does not have a notion of release vs debug builds. Afaik we should enable Werror everywhere we encounter it as it makes upgrading gcc harder.
