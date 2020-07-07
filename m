From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: brasero: displays generinc icon when Alt-Tab'ing in Gnome
Date: Tue, 07 Jul 2020 23:41:14 +0000
Message-ID: <92585.c655195636@nixpkgs.nixlore.dev>
In-Reply-To: <92585@nixpkgs.nixlore.dev>
References: <92585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92585#issuecomment-655195636
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How did you install it and how are you running it?

I guess it might have something to do with the fact that `${brasero}/bin/brasero` package is a shell script that runs `${brasero-original}/bin/brasero` which is another shell script. And on Linux, `argv[0]` (passed through `-a` argument of `exec` builtin) is ignored when `exec`ing scripts.
