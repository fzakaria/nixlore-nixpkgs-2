From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: implement `LD_FALLBACK_PATH` environment variable
Date: Wed, 16 Aug 2023 02:31:01 +0000
Message-ID: <248547.c1679874169@nixpkgs.nixlore.dev>
In-Reply-To: <248547@nixpkgs.nixlore.dev>
References: <248547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248547#issuecomment-1679874169
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sure, a separate `glibc` will solve Steam issues.

:+1:

> But doing this to the default `glibc` also allows to cheaply replace `libpulse` with https://github.com/oxij/libcardiacarrest at build-time

Meh, I already carry a (large) patch that simply disables `libpulse` throughout nixpkgs (and sets `libpulse.meta.broken=true` to be sure).  It's not that hard.  I just don't want to fight the people who seem religiously opposed to merging it; it isn't that important to me.

> and then replace back with `libpulse` on per-app basis at runtime, for instance.

That is a pretty esoteric use case.

Wouldn't it make more sense for `libcardiacarrest` to have an environment variable that causes it to `dlopen()` `libpuslse` and forward all calls to it?

I get really nervous about fiddling around with glibc's dynamic loader, nixpkgs-wide.  There is a lot of voodoo in there, and a long history of exploits when environment variables are consulted during the dynamic loading process.  I think this is a cool feature but for it to be on-by-default everywhere... I'm not sure about the cost/benefit there.
