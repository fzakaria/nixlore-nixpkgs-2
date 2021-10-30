From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wayland by default now on KDE (??) + clock broken
Date: Sat, 30 Oct 2021 11:12:00 +0000
Message-ID: <143272.c955192377@nixpkgs.nixlore.dev>
In-Reply-To: <143272@nixpkgs.nixlore.dev>
References: <143272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143272#issuecomment-955192377
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but I made a few changes to security.wrappers in fedd7cd6.

That may be unrelated.

I found the related upstream issue https://bugs.kde.org/show_bug.cgi?id=400451
The cause here is that `ld.so` rejects `TMPDIR`, `TZDIR` and some other env vars in secure-excution mode, including programs with `setuid` or capabilities. See [ld.so(8)](https://man7.org/linux/man-pages/man8/ld.so.8.html#ENVIRONMENT) In our case, `kwin_wayland` has capabilities set. 

But I'm still not sure how we could workaround this. Currently my thought is to patch `kwin_wayland_wrapper` and `kwin_wayland` to let the wrapper pass these envvars in other ways, like renaming envvar name or passing through arguments.
If there's a better way to workaround, please point it out.
